---
name: affinity-reference-analysis
description: "Analyze supplied design references for composition, typography, grading, lighting, and depth; adapt their principles into editable Affinity designs with the requested reference fidelity."
---

# Affinity Reference Analysis

Interpret visual references and translate their useful design principles into professional, editable Affinity compositions. Support analysis-only requests as well as design execution; inspecting a reference does not itself authorize unrelated document changes.

## Inspect the actual reference

Whenever the user supplies an inspiration image, screenshot, poster, mood board, or other visual reference, access and inspect it before creating or modifying the design. Use a supported image-viewing capability and confirm all relevant references are visible. Do not infer their appearance from a filename, caption, or inaccessible link.

If a reference cannot be accessed or visually inspected, report which one is missing and request access through the appropriate channel. Continue independent work such as checking supplied copy or dimensions, but do not invent reference characteristics or claim reference fidelity. Do not replace the inaccessible reference with an unrelated style.

## Interpret relationships and intent

Identify the overall style and art direction, then connect observable choices to their role in the design:

- Composition, grid, alignment anchors, proportions, and reading sequence: how do they establish hierarchy and the focal point?
- Font characteristics, widths, weights, scale relationships, line breaks, and spacing: how do they express personality and control pace? Treat font identity as uncertain unless verified.
- Color palette and relationships, backgrounds, texture, light, shadows, and depth: how do they establish mood, separation, or emphasis?
- Imagery, cropping, scale, placement, masks, and layering: how do subject position and overlap interact with text and negative space?
- Graphic and decorative elements, density, rhythm, and restraint: what meaning or structure do they add?
- Emotional impact and probable audience: which visible decisions support that reading, and which are uncertain inferences?

Give concise, evidence-based design rationale, not merely an inventory of objects. Distinguish essential characteristics from incidental content, artifacts, or weaknesses. For multiple references, identify a shared visual language and assign compatible roles to their strongest features. Resolve conflicts deliberately instead of assembling unrelated details from every image.

## Interpret color, light, and depth

For photographic references, determine the intended mood and treatment before selecting a palette or grading approach. Identify white balance/temperature, saturation, black/white points, highlight rolloff, midtone contrast, shadow color, and skin treatment. Distinguish intentional stylization from clipping, compression, or a poor reproduction; do not infer an exact preset or adjustment recipe from the finished pixels.

Read primary and visible secondary light from highlights, form/cast shadows, reflections, and ambient fill. Describe direction, apparent hardness, relative intensity, temperature, and environmental bounce with appropriate uncertainty. Identify whether shadows establish real contact/perspective or graphic layer separation. Read depth through overlap, scale, tonal separation, sharpness, texture, and atmosphere rather than assuming smoke or rim light is required.

Compare these relationships with the user's source assets before execution. Identify which exposure, color, masks, or local lighting differences can be corrected without erasing identity or natural proportions. Flag opposing illumination, missing crop coverage, or inadequate detail when these limit the match. Adapt the reference's logic to the assets; do not mechanically copy every effect or add unsupported highlights and shadows. For nonphotographic work, assess the illustrated or graphic lighting language without inventing physical light sources.

## Choose the fidelity

Follow an explicit user preference; otherwise default to **balanced adaptation**. Infer a clear preference from the request rather than asking about every minor choice.

| Mode | Preserve and adapt |
|---|---|
| Close reference | Follow composition, hierarchy, relative proportions, and design language closely while adapting the user's content and assets. |
| Balanced adaptation | Preserve recognizable visual character while making meaningful improvements for the user's content, brand, audience, and canvas. |
| Creative inspiration | Extract underlying principles and develop an original composition suited to the brief. |

State the chosen mode and the few characteristics that will carry the reference's identity. Resolve different aspect ratios, longer copy, missing imagery, brand restrictions, or viewing distances through intentional adaptation. Preserve essential character without copying incidental defects or forcing a generic template. Honor approved logos and facts; a reference does not authorize altering them. Make routine creative adjustments within scope without requesting approval for every spacing or crop decision.

## Translate into Affinity

Discover available Affinity MCP tools, inspect the target document, and consult live SDK documentation before automation. Use the installed `affinity` skill for operational detail when available, but verify supported text, vector, image, effects, mask, and grouping capabilities. Never invent MCP tools or SDK methods.

Save a separately named editable working copy before changing an existing client document; never overwrite it without permission. Reconstruct layout relationships with native editable text and vector objects wherever supported. Place images on separate layers, preserve original assets, name layers by role, group related elements, and use nondestructive masks and adjustments where supported. Match spacing and proportions with measured relationships rather than blindly copying pixel coordinates onto a different canvas.

Keep typography editable whenever technically possible. Report missing fonts and offer identified alternatives rather than silently substituting. If a feature cannot remain fully editable, disclose the limitation and retain its source or a more editable alternative. Never import the reference image and present it as the finished design, rasterize the whole layout, or flatten the entire composition. A reference layer, if useful, must remain clearly labeled and excluded from final artwork.

## Compare and refine

1. Render or capture the actual Affinity document and inspect it alongside the reference at comparable whole-layout scales; inspect detail separately when needed.
2. Compare composition, focal priority, type proportions and rhythm, spacing, color grading and skin treatment, lighting direction/quality, shadow behavior, crop/layering, depth, texture, density, and overall visual character as relevant. Align crops/aspect ratios when comparing so framing differences are not mistaken for design defects.
3. Distinguish intentional adaptations from execution mistakes against the chosen fidelity mode. Correct meaningful unintended differences while preserving improvements required by the brief.
4. Re-render after corrections and inspect again. Continue while useful, supported corrections remain; if access, missing assets, or SDK limits prevent the intended fidelity, report the gap rather than claiming a match.

Judge fidelity by design relationships, not pixel identity alone. Deliver the editable result and requested outputs with the chosen mode, important adaptations, observed remaining differences, paths, and verification limits. Do not claim a match without inspecting the actual rendered output.

## Optional coordination and fallback

Use `affinity-poster-design` for full composition, `affinity-anti-ai-slop` for distinctiveness, `affinity-typography` for type, `affinity-branding` for identity adaptation, `affinity-design-review` for formal comparison/QA, or `affinity-print-ready` for output preparation when available and relevant. None is a prerequisite for reference analysis.

If direct Affinity automation is unavailable, provide a clearly identified editable fallback such as SVG with live text, vector shapes, and separate images, plus an Affinity assembly plan suited to the requested scope. Explain font, effects, layer/group, and import limitations. Analysis may still use the visible reference, but the fallback must not be represented as a native Affinity file or a visually verified Affinity result.
