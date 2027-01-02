---
name: affinity-anti-ai-slop
description: "Diagnose and refine generic AI-looking Affinity graphic designs through purposeful art direction, distinctive imagery, typography, and composition while preserving the intended style."
---

# Affinity Anti-AI Slop

Refine graphic design by connecting every visual decision to the message, audience, and intended style. Distinctiveness comes from specific art direction and relationships between elements, not from a prescribed visual trend.

## Inspect before diagnosing

Read the brief and brand constraints, inspect the actual rendered design and any supplied references, and identify the intended visual character. Do not claim a visual diagnosis from layer names or a text description alone. If the image is inaccessible, give a clearly labeled preliminary critique and request the missing visual through the available channel.

Describe concrete evidence: which element competes with the headline, which repeated container weakens hierarchy, or which decorative treatment conflicts with the audience. Do not call a design generic merely because it is colorful, dense, symmetrical, or uses a fashionable technique.

## Replace defaults with purpose

| Symptom to investigate | Useful design response |
|---|---|
| Gradients, glow, shadows, or glassmorphism applied everywhere | Keep treatments that explain lighting, depth, brand character, or emphasis; remove effects without a role. |
| Rounded rectangles, cards, pills, and badges around unrelated content | Group through alignment, spacing, type, rules, or imagery where those better express relationships. |
| Random blobs, stars, arrows, particles, or ornamental marks | Develop a meaningful motif from the subject or brand; remove marks that communicate nothing. |
| A generic futuristic palette or neon aesthetic | Choose color, materials, and typography from the brief rather than from an AI-design default. |
| Interchangeable stock scenes or synthetic-looking hero imagery | Prefer relevant client assets, authentic photography, purposeful illustration, or a typographic concept. |
| Repeated headline/hero/footer layouts across unrelated briefs | Reconsider reading order, image scale, asymmetry, editorial rhythm, and focal relationships. |
| Artificial-looking type or decorative letter effects | Repair font selection, genuine weights, spacing, line breaks, glyphs, and optical alignment. |
| Clutter and competing focal points | Decide what must be read first, then rebalance contrast, density, and negative space. |

These are diagnostic prompts, not bans. Preserve intentional gradients, maximalism, vintage ornament, expressive distortion, luxury detail, playful shapes, or experimental composition when they serve the project. Do not replace every design with neutral minimalism or reduce character simply to make it cleaner.

## Check photographic integration

When photography or compositing is present, inspect the actual result against the reference and source assets where available:

- **Light and shadows:** Look for opposing illumination, unexplained rim lights/glow, inconsistent shadow direction or softness, floating contacts, and dark outlines masquerading as ambient occlusion. Establish the light and receiving surface before correcting a physical shadow. Preserve deliberate graphic shadows when they fit the reference.
- **Color and skin:** Look for temperature/exposure mismatches, oversaturated skin, crushed clothing, clipped highlights, artificial HDR, or a global preset that conceals differences between photographs. Correct individual sources with scoped adjustments while preserving natural complexions or the reference's explicit stylization.
- **Edges and identity:** Look for spill, halos, lost hair/fabric, uniformly feathered silhouettes, artificial color fades, changed facial features, or distorted proportions. Refine masks locally and preserve original photographic detail; do not hide weak edges with more atmosphere.
- **Texture and depth:** Look for excessive sharpening, mismatched grain, repeated procedural holes, evenly spread distress, and generic smoke that flattens overlaps. Match texture scale/material and use selective overlap, tonal separation, and motivated shadows. Add reflections or bounce only where the scene supports them.

An effect is not a remedy simply because it is irregular, cinematic, or technically elaborate. Keep it only when the inspected composition improves. These checks do not require adding photography or realistic lighting to a typographic or illustrative design.

## Refine within scope

- Prioritize changes by their effect on communication: hierarchy and concept before decorative polish. Preserve useful irregularity, recognizable brand elements, approved content, and the user's selected direction.
- When refinement is authorized, make coherent changes to the design itself. If the user requests critique only, provide prioritized findings and concrete remedies without editing the document.
- Discover the available Affinity MCP capabilities and consult live SDK documentation before automating edits. The installed `affinity` skill can supply operational details when available; never invent APIs or assume an effect is supported.
- Inspect the target layers and protect the existing client file with a separately named working copy. Never overwrite it without permission. Preserve source assets, live text, editable vectors, separate image layers, meaningful names, and useful groups. Use nondestructive masks and adjustments where supported; never flatten the entire composition.
- Render and inspect after each major refinement, comparing with the original, supplied reference, and intended direction. Confirm that removing an effect did not erase hierarchy or brand character. Inspect detail as well as the thumbnail composition; correct visible problems and inspect the updated result again. If source or tool limits prevent a correction, report the remaining issue rather than declaring success from an executed command.

## Handoff

Explain the important improvements through visible evidence and their purpose. Report what was inspected, what remains unresolved, and where the editable revision was saved. Use `affinity-design-review` for a requested formal score, `affinity-typography` for substantial type work, or `affinity-poster-design` for a full new composition when those skills are available; they are optional.

If Affinity automation is unavailable, report the limitation and provide a labeled editable alternative or a precise layer-by-layer revision plan, according to the requested scope. An SVG may retain live text and vectors but requires an Affinity import check. Do not present an imported reference or a flattened generated image as an editable redesign, and do not claim visual verification without seeing the result.
