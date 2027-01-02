# Source this file from ~/.zshrc. Personal skills are edited only in this clone.
typeset -g CODEX_SKILLS_REPO="${${(%):-%x}:A:h:h}"

_skills-check() {
  local root
  root=$(command git -C "$CODEX_SKILLS_REPO" rev-parse --show-toplevel 2>/dev/null) || return
  [[ "$root" == "$CODEX_SKILLS_REPO" ]] || { print -u2 'The canonical skills repository has moved.'; return 1; }
  [[ $(command git -C "$root" remote get-url origin) == 'https://github.com/lloydryan/SKILLS.git' ]] || {
    print -u2 'Unexpected origin. Inspect the repository before continuing.'; return 1
  }
}

_skills-main() {
  [[ $(command git -C "$CODEX_SKILLS_REPO" branch --show-current) == main ]] || {
    print -u2 'Switch to main after preserving your current work.'; return 1
  }
}

_skills-link() {
  local folder destination skill_root="${CODEX_HOME:-$HOME/.codex}/skills"
  command mkdir -p "$skill_root" || return
  for folder in "$CODEX_SKILLS_REPO"/*/SKILL.md(N); do
    folder=${folder:h}
    destination="$skill_root/${folder:t}"
    if [[ -L "$destination" && "${destination:A}" == "${folder:A}" ]]; then
      continue
    fi
    if [[ -e "$destination" || -L "$destination" ]]; then
      print -u2 "Preserved existing entry; cannot link: $destination"
      return 1
    fi
    command ln -s "$folder" "$destination" || return
  done
}

skills-status() {
  _skills-check || return
  command git -C "$CODEX_SKILLS_REPO" status --short --branch
}

skills-pull() {
  _skills-check && _skills-main || return
  command git -C "$CODEX_SKILLS_REPO" fetch origin || return
  local behind
  behind=$(command git -C "$CODEX_SKILLS_REPO" rev-list --count HEAD..origin/main) || return
  if (( behind > 0 )); then
    if [[ -n $(command git -C "$CODEX_SKILLS_REPO" status --porcelain) ]]; then
      print -u2 'Remote changes are available. Review and commit your local changes before pulling.'
      return 1
    fi
    command git -C "$CODEX_SKILLS_REPO" merge-base --is-ancestor HEAD origin/main || {
      print -u2 'Local and remote histories diverged. Resolve the history explicitly; nothing was merged.'; return 1
    }
    command git -C "$CODEX_SKILLS_REPO" merge --ff-only --no-autostash origin/main || return
  else
    print 'No incoming changes on origin/main.'
  fi
  command ruby "$CODEX_SKILLS_REPO/scripts/validate-skills.rb" && _skills-link
}

skills-new() {
  _skills-check || return
  if (( $# < 1 || $# > 2 )); then
    print -u2 'Usage: skills-new <kebab-case-name> [description]'; return 2
  fi
  local name="$1" description="${2:-Run the ${1//-/ } workflow when the user requests this skill.}"
  if (( ${#name} > 64 )) || ! [[ "$name" =~ '^[a-z0-9]+(-[a-z0-9]+)*$' ]]; then
    print -u2 'Use a kebab-case name of at most 64 characters.'; return 2
  fi
  local folder="$CODEX_SKILLS_REPO/$name" global="${CODEX_HOME:-$HOME/.codex}/skills/$name"
  if [[ -e "$folder" || -L "$folder" || -e "$global" || -L "$global" ]]; then
    print -u2 'That name already exists. Existing files were preserved.'; return 1
  fi
  command git -C "$CODEX_SKILLS_REPO" check-ignore -q -- "$name/SKILL.md"
  case $? in
    0) print -u2 'This name is ignored by Git; choose another name or review ignore rules.'; return 1 ;;
    1) ;;
    *) return 1 ;;
  esac
  # Ruby safely quotes the supplied description and refuses to replace a file.
  command ruby -rjson -rfileutils - "$folder" "$name" "$description" <<'RUBY'
folder, name, description = ARGV
abort 'Description must contain 1–1024 characters' unless (1..1024).cover?(description.strip.length)
Dir.mkdir(folder)
File.open(File.join(folder, 'SKILL.md'), File::WRONLY | File::CREAT | File::EXCL) do |file|
  file.write("---\nname: #{name}\ndescription: #{JSON.generate(description)}\n---\n\n# #{name.split('-').map(&:capitalize).join(' ')}\n\nFollow the user's requested #{name.tr('-', ' ')} workflow. Add the task-specific instructions and supporting resources here before using this starter for real work.\n")
end
RUBY
  (( $? == 0 )) || return
  command ruby "$CODEX_SKILLS_REPO/scripts/validate-skills.rb" "$folder" || return
  _skills-link || return
  command git -C "$CODEX_SKILLS_REPO" add -- "$name/SKILL.md" || return
  print -r -- "Created and staged: $folder/SKILL.md"
  print 'Edit the starter instructions, then review with skills-status. No commit or push was made.'
}

skills-push() {
  if (( $# != 1 )) || [[ -z "${1//[[:space:]]/}" ]]; then
    print -u2 'Usage: skills-push "Commit message"'; return 2
  fi
  _skills-check && _skills-main || return
  command ruby "$CODEX_SKILLS_REPO/scripts/validate-skills.rb" || return
  command git -C "$CODEX_SKILLS_REPO" fetch origin || return
  if [[ $(command git -C "$CODEX_SKILLS_REPO" rev-list --count HEAD..origin/main) != 0 ]]; then
    print -u2 'origin/main has incoming commits. Run skills-pull and resolve any divergence before publishing.'; return 1
  fi
  local changes ahead file answer
  changes=$(command git -C "$CODEX_SKILLS_REPO" status --porcelain) || return
  ahead=$(command git -C "$CODEX_SKILLS_REPO" rev-list --count origin/main..HEAD) || return
  if [[ -z "$changes" && "$ahead" == 0 ]]; then
    print 'Nothing to commit or push.'; return 0
  fi
  command git -C "$CODEX_SKILLS_REPO" status --short --branch
  command git -C "$CODEX_SKILLS_REPO" --no-pager diff origin/main -- || return
  while IFS= read -r -d $'\0' file; do
    command git --no-pager diff --no-index -- /dev/null "$CODEX_SKILLS_REPO/$file"
    (( $? <= 1 )) || return 1
  done < <(command git -C "$CODEX_SKILLS_REPO" ls-files --others --exclude-standard -z)
  print -r -- "Commit message: $1"
  print -n 'Review the diff for secrets. Type publish to commit and push these changes: '
  IFS= read -r answer || return 1
  [[ "$answer" == publish ]] || { print 'Cancelled. No commit or push was made.'; return 1; }
  command git -C "$CODEX_SKILLS_REPO" add --all || return
  command git -C "$CODEX_SKILLS_REPO" diff --cached --check || return
  if ! command git -C "$CODEX_SKILLS_REPO" diff --cached --quiet; then
    command git -C "$CODEX_SKILLS_REPO" commit -m "$1" || return
  fi
  command git -C "$CODEX_SKILLS_REPO" push origin main
}

skills-open() {
  _skills-check || return
  (( $+commands[code] )) || { print -u2 'Install the VS Code shell command: code.'; return 1; }
  command code --new-window "$CODEX_SKILLS_REPO"
}
