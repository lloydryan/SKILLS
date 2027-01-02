#!/usr/bin/env ruby
# Uses macOS's bundled Ruby/YAML; no Python packages are required.
require 'yaml'
require 'pathname'

repo = File.expand_path('..', __dir__)
paths = ARGV.empty? ? Dir.glob(File.join(repo, '*/SKILL.md')).map { |p| File.dirname(p) } : ARGV
names = {}
failed = false
paths.sort.each do |folder|
  begin
    path = File.join(File.expand_path(folder), 'SKILL.md')
    text = File.read(path, encoding: 'UTF-8')
    match = text.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
    raise 'Missing YAML frontmatter' unless match
    data = YAML.safe_load(match[1], [], [], false)
    raise 'Frontmatter must be a mapping' unless data.is_a?(Hash)
    %w[name description].each do |key|
      raise "Missing or empty #{key}" unless data[key].is_a?(String) && !data[key].strip.empty?
    end
    name = data['name']
    raise 'Use a kebab-case name of at most 64 characters' unless name.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && name.length <= 64
    raise 'Folder must match the skill name' unless File.basename(File.expand_path(folder)) == name
    raise 'Description must be at most 1024 characters' if data['description'].length > 1024
    raise 'Description contains an unfinished placeholder' if data['description'].start_with?('[TODO:')
    raise 'Skill instructions must not be empty' if text[match.end(0)..-1].strip.empty?
    raise "Duplicate skill name: #{name}" if names[name]
    names[name] = true
    interface = File.join(folder, 'agents', 'openai.yaml')
    if File.file?(interface)
      metadata = YAML.safe_load(File.read(interface), [], [], false)
      raise 'agents/openai.yaml must be a mapping' unless metadata.is_a?(Hash)
    end
    puts "Valid: #{name}"
  rescue StandardError => e
    warn "Invalid #{folder}: #{e.message}"
    failed = true
  end
end
abort 'No skills found' if paths.empty?
exit(failed ? 1 : 0)
