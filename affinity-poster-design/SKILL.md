---
name: affinity-poster-design
description: "Create or refine editable Affinity posters, advertisements, academic posters, and social graphics, including photographic color grading and image compositing within those layouts."
---

# Affinity Poster Design

Create distinctive, professionally composed Affinity designs that the user can continue editing by hand. This is the primary coordination skill for posters and related graphics, including integrating photography; use only the specialties the assignment needs. During refinement, preserve the approved layout and major elements unless a redesign is requested. Changing a layout does not authorize altering a subject's facial identity or natural proportions.

## Establish the direction

- Identify the purpose, audience, main message, required copy, brand assets, output dimensions, viewing distance, and requested deliverables. Inspect supplied assets and actual visual references before designing. Ask only for missing information that materially blocks the work; state reasonable working assumptions.
- Choose an intentional visual idea suited to the brief: editorial, photographic, typographic, illustrative, luxury, playful, vintage, experimental, or another appropriate direction. Explain the direction briefly through its communication goal. Do not reuse the same centered headline, hero image, and badge arrangement for every project.
- Establish the reading sequence and focal point before adding detail. For advertisements and promotions, make the offer and action clear. For events, protect date, venue, and booking information. For academic posters, prioritize navigable sections, readable figures, methods/results relationships, and source accuracy. Adapt social graphics for their actual display size and crop.
- Use the user's approved facts. Draft headlines or calls to action when copywriting is part of the request; do not invent prices, claims, sponsors, research results, or event details.
- Follow approved brand constraints and inspect existing logos before placement. Preserve their proportions and approved colors; altering an existing logo requires authorization.

## Verify the execution environment

Discover available Affinity MCP tools and read the live SDK preamble and relevant documentation before scripting. When installed, the `affinity` skill provides operational guidance; these design decisions remain usable without it. Verify current capabilities rather than inventing tool names, SDK methods, export flags, or font support.

Inspect the target document, dimensions, layers, fonts, and application version. Render and inspect an existing composition before making visible changes. Work only on the document the user identified or one created for this task. Preserve original assets and save an editable working copy under a new name before changing an existing client document; obtain permission before overwriting an existing file. Honor the application's actual file-access permissions.

## Compose and build

1. Establish a grid, margins, alignment anchors, and a spacing rhythm suited to the content. Use negative space to separate reading levels. Break the grid only when the exception strengthens the focal point or meaning.
2. Build primary, secondary, and supporting information at deliberately different visual weights. Judge balance by optical mass as well as coordinates; equal boxes do not guarantee visual balance.
3. Choose typography for the brand and viewing conditions. Use available, appropriately licensed fonts; report missing requested faces and propose alternatives without silent substitution. Keep important copy readable at intended size; avoid shrinking essential information merely to fit. Check line breaks, tracking, leading, and headline-to-image relationships.
4. Place imagery with intentional subject scale, crop, gaze direction, and room for copy. Preserve the original file; use separate image layers, editable crops, and nondestructive masks or adjustments where supported. Use authentic, relevant imagery rather than generic stock scenes.
5. Create native editable text and vector objects wherever supported. Name layers by role, group related content, and separate background, imagery, typography, brand assets, and supporting details as appropriate. Organize for human editing rather than imposing a fixed layer template. Keep reusable elements editable and avoid unnecessary rasterization.
6. Use color, texture, illustration, gradients, shadows, or decorative elements only when they support the chosen direction. Restraint may mean few elements or a controlled dense composition; it does not mandate minimalism.

Never flatten the entire composition or substitute a generated poster image for an editable Affinity design. If generated imagery is requested, treat it as an image component with separate live typography and vector structure.

## Integrate photography

For photographic grading, relighting, cutouts, or image compositing, read [references/photographic-compositing.md](references/photographic-compositing.md). It covers source-light analysis, individual grading, edge treatment, physical versus graphic shadows, and depth. Skip that workflow for designs without relevant photographic work.

Choose treatments from the inspected reference and actual source lighting. Use separate, clipped or nested adjustments and masked lighting/shadow layers as supported; do not impose one preset on every photograph or add every possible effect. Preserve facial identity, natural proportions, and original photographic detail. In a graphic montage, use intentional overlap and tonal separation without pretending the subjects share a physical ground plane.

## Coordinate relevant specialties

The following skills are optional specialists, not mandatory stages or dependencies. If unavailable, handle the relevant concern directly.

| Need | Skill |
|---|---|
| Interpret a supplied inspiration image or mood board | `affinity-reference-analysis` |
| Diagnose generic decoration or repetitive art direction | `affinity-anti-ai-slop` |
| Resolve font choice, hierarchy, spacing, or complex text | `affinity-typography` |
| Apply an existing identity or develop a reusable client system | `affinity-branding` |
| Perform a formal rendered review and quality scoring | `affinity-design-review` |
| Prepare production files or digital variants | `affinity-print-ready` |

## Inspect and deliver

Render or capture the actual target document through a supported tool. Inspect the whole composition at thumbnail and intended display size, then inspect text, edges, masks, image quality, overflow, and clipping in detail. For photographic work, compare the actual grading, lighting, shadows, and integration with the reference and the original sources. Correct meaningful defects in small steps, rendering and inspecting after each major refinement. Check important copy against the brief and verify the native layer structure separately from the preview. A successful edit command is not evidence of a successful visual result; report unresolved source or inspection limits instead of claiming completion from settings alone.

Save the editable native document and requested exports under distinct names. Report paths, dimensions, design direction, any missing assets or fonts, and what was actually inspected. Do not claim a visual review occurred when the render could not be seen.

If direct Affinity automation is unavailable, identify the limitation and provide a clearly labeled editable fallback appropriate to the request, such as an SVG with live text and separate vector/image objects, plus an Affinity assembly guide. Explain font, grouping, effects, and import limitations; do not label the fallback a native Affinity document or promise perfect editability after import. Never flatten the whole design as the fallback.
