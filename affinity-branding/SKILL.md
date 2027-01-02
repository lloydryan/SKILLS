---
name: affinity-branding
description: "Create or apply client-specific visual identity systems in Affinity, including reusable brand profiles, palettes, typography, logo usage, imagery, and consistency across marketing materials."
---

# Affinity Branding

Develop or apply a coherent client-specific identity across editable Affinity materials. Distinguish applying an established identity from developing a new one; a request for a poster does not authorize a rebrand.

## Inspect the identity first

Inspect existing guidelines, logos, approved marketing materials, fonts, palettes, photography, illustrations, and supplied client profiles before designing. Check actual asset files and visual references rather than assuming their appearance from filenames. Identify the intended audience, positioning, personality, communication goal, and which source takes precedence when materials conflict.

Separate established rules from inferred patterns and proposed additions. Use supported observations to explain a direction; do not invent market research, audience data, or client approval. Ask about conflicts that materially change the identity, while making routine layout choices within the established system.

## Build or apply the system

- **Color:** Define primary, supporting, neutral, and accent roles with deliberate relationships and usable contrast. Record RGB/HEX for screen use and verified CMYK, spot, or profile-dependent specifications when available for print. Do not treat an unprofiled numerical conversion as an approved print color.
- **Typography:** Define complementary roles, available families and weights, hierarchy, and characteristic spacing. Confirm fonts are available and appropriately licensed; report missing fonts before substituting. Keep typography editable.
- **Logo:** Use the approved artwork, correct aspect ratio, approved variant, and clear space. Follow the supplied minimum-size and placement rules. If guidelines are absent, propose and label a practical clearance and scale, then test visually. Do not distort, recolor, trace, redesign, or alter existing logos without authorization, and do not invent an official rule.
- **Imagery:** Establish subject matter, crop, light, color treatment, authenticity, and illustration character. Ground grading in approved references: define temperature, contrast, saturation, skin treatment, and the role of shadows/atmosphere without imposing one numerical preset on different sources. Preserve source assets, natural identity/proportions, and prefer useful art direction over interchangeable stock imagery. Do not force every client into the same photographic style or invent an approved look from a one-off experiment. Keep photographic grades from unintentionally recoloring approved logos or brand tokens.
- **Graphic language:** Develop meaningful, reusable shapes, rules, textures, patterns, or framing devices. Define their role and variation limits so they form a recognizable system rather than random decoration.
- **Applications:** Check the system across the requested formats, including differences in size, viewing distance, and content density. Maintain recognizable relationships while adapting composition; consistency does not require identical layouts.

When a reusable client profile is requested or would directly support the ongoing project, use [references/brand-profile.md](references/brand-profile.md). Keep the profile and client assets in the user's designated project location, separate from this installed skill. Never hardcode a client's identity into these reusable instructions or mix one client's files into another's profile.

## Affinity implementation

Discover the available Affinity MCP tools and consult current SDK documentation before editing; the installed `affinity` skill can provide operational details when present. Inspect the target document, font availability, layer structure, swatch/style support, and save/export capabilities. Never invent unsupported shared libraries, style APIs, or asset synchronization.

Work on a separately named editable copy of an existing client document and preserve original assets. Never overwrite existing files without permission. Use native swatches, text styles, vector symbols, or reusable groups where supported and appropriate; otherwise keep a clear specification and editable objects. Name layers and groups by their purpose, keep images on separate layers, and use nondestructive masks and adjustments where supported. Avoid unnecessary rasterization and never flatten the entire composition.

## Verify and hand off

Inspect the actual rendered applications against the approved guidelines and source assets. Check logo proportion and clearance, palette use, type roles, image treatment, contrast, and consistency across the requested variants. Where photography is used, compare grading and lighting character across the set while allowing source-specific corrections; check skin and brand colors after shared finishing adjustments. Correct unintended differences and inspect the revised output. Verify editability through the native structure rather than through previews alone.

Deliver the editable documents, requested exports, and any project-specific profile with sources, unresolved decisions, and missing assets or fonts. Use `affinity-typography`, `affinity-poster-design`, or `affinity-design-review` when their specialties are relevant and available; none is required for ordinary brand work.

If direct Affinity automation is unavailable, explain the limitation and supply a clearly identified editable identity specification or vector/text fallback suited to the task, with import and assembly instructions. Do not call a flattened brand board an editable identity system or claim an uninspected result is brand-compliant.
