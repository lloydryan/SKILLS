---
name: affinity-design-review
description: "Inspect rendered Affinity graphic designs and their editable structure, score evidence-based quality with a 100-point rubric, and refine defects when authorized. Use for design QA or critique."
---

# Affinity Design Review

Evaluate actual graphic design output and refine meaningful defects when authorized. A professional review needs visible evidence and native-structure checks; a successful tool call does not prove design quality.

## Establish evidence and scope

Identify the target document or export, intended audience and dimensions, source copy, reference images, brand rules, and production requirements. Respect a critique-only request; do not edit merely because this skill supports refinement.

Discover available Affinity MCP capabilities and current SDK documentation. Use the installed `affinity` operational skill when available. Obtain an actual render or capture of the target spread/page and inspect it. Confirm that the image corresponds to the current document and revision. If reviewing an export, inspect that file as well as the document preview when available.

If the design cannot be seen, say that visual inspection is blocked and give only a clearly labeled preliminary checklist or metadata findings. Never invent observations or scores. If only a flattened preview is available, review its visible qualities but mark native editability, missing resources, and hidden text as unverified.

## Inspect at useful scales

Compare the actual output with supplied references and, for photo manipulation, the original photographs when available. Evaluate intentional adaptations against the brief, rather than demanding identical pixels or physical realism from an intentionally graphic composition.

- At thumbnail or reduced scale, evaluate the focal point, reading order, balance, negative space, visual density, and character.
- At intended reading size or a credible scale simulation, check message clarity, hierarchy, important details, and viewing-distance suitability. State the limits of an on-screen simulation for large-format work.
- At close detail, inspect spacing, kerning, leading, alignment, mask edges, artifacts, image sharpness, and text against busy backgrounds.
- For photographic work, compare exposure, temperature, saturation, highlight/midtone/shadow response, and skin treatment across subjects and environment. Identify clipped highlights, crushed blacks, artificial HDR, or excessive sharpening; preserve deliberate reference-based stylization.
- Check the inferred primary/secondary light, ambient fill, and environmental color against existing highlights and shadows. For physical scenes, inspect contact, cast/form shadows, occlusion, perspective, direction, softness, falloff, and receiving surfaces. Distinguish intentional graphic shadows from implausible attempts at physical grounding; do not require new lighting effects.
- Inspect hair/clothing boundaries, edge halos/spill, irregular print transitions, grain/material consistency, and front/back ordering of overlaps and atmosphere. Compare source identity and natural proportions where source evidence exists. Flag blanket smoke, repetitive texture, or excessive glow when it weakens actual integration or hierarchy.
- Compare live text with the approved copy for spelling, grammar, names, dates, prices, units, contact details, and omitted content. Do not rewrite factual or legal copy as a cosmetic fix.
- Inspect frames, bounds, clipping, masks, hidden layers, and overflow indicators through supported document queries where possible. A screenshot cannot prove the absence of overset text outside a visible frame.
- Check logo usage, palette, typography, imagery, and graphic language against actual brand assets or the stated identity direction. Diagnose generic AI aesthetics through specific purposeless effects, stock imagery, repetitive layouts, or artificial type; do not penalize an intentional style merely for being bold or ornate.
- Inspect native layer types and organization: live text, editable vectors, separate image layers, named groups, original resources, nondestructive masks/adjustments, and the saved editable master. For claimed photographic edits, verify adjustment scope, masks, enabled effects, and separately editable lighting/shadow treatments through supported queries. Treat export quality and native editability as separate evidence.

## Score consistently

Read [references/review-rubric.md](references/review-rubric.md) when scoring. Use exactly these weights:

| Category | Maximum |
|---|---:|
| Composition and visual hierarchy | 20 |
| Typography | 20 |
| Color and contrast | 15 |
| Brand consistency | 15 |
| Imagery and art direction | 15 |
| Technical quality and editability | 15 |
| **Total** | **100** |

Support every category score with observed evidence and consequential deductions. These are design judgments, not instrument measurements. Aim for at least 90/100 through real refinement; never raise scores to satisfy the target. When a category cannot be assessed, mark it unverified and report only an explicitly partial subtotal over the assessable maximum. Do not scale it to 100 or claim a complete pass.

## Refine and recheck

When changes are authorized, prioritize blockers and high-impact hierarchy, readability, brand, or production defects. Save a separately named editable working copy before changing an existing client document; never overwrite it without permission. Use verified APIs, keep text/vectors editable, preserve original assets and separate image layers, and retain meaningful names and groups. Use nondestructive edits where supported and never flatten the whole design.

Make a coherent correction, render the updated result, and inspect affected areas plus the whole composition for regressions. Re-score only from new evidence. Continue while authorized changes can meaningfully improve the result. Stop and report the actual score and remaining issues when the target is reached, further changes add no material value, or missing assets, unavailable controls, or inspection limits block progress. Do not loop indefinitely to manufacture 90 points.

For substantial fixes, optionally use `affinity-typography`, `affinity-branding`, `affinity-anti-ai-slop`, `affinity-reference-analysis`, or `affinity-print-ready` if available and relevant. Their absence does not block this review.

## Report

Provide the verdict, evidence source and revision, category scores or partial assessment, highest-impact findings, changes actually made, remaining issues, and saved file paths. A 90+ visual score does not override an unresolved critical factual error or production blocker.

If Affinity automation is unavailable, review supplied renders when possible and clearly distinguish visual findings from unverified native structure. Provide an actionable revision plan or labeled editable fallback for authorized redesign work; never substitute a flattened image for a native editable deliverable. Do not claim edits, export checks, or visual inspection that did not occur.
