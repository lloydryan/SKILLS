---
name: affinity-print-ready
description: "Prepare editable Affinity documents for professional print or digital delivery, including dimensions, color profiles, resolution, bleed, preflight, and verified PDF, SVG, PNG, or JPEG exports."
---

# Affinity Print Ready

Prepare professional print files and digital exports while preserving the original editable Affinity document. Production settings follow the destination; do not apply a print workflow to digital-only graphics.

## Establish the output specification

Identify print, digital, or both. Read supplied printer/platform requirements and inspect the actual document, units, trim size, page/artboard count, color mode/profile, placed image sizes, fonts, bleed, and safe area. Ask for missing specifications that materially affect a production handoff; distinguish working defaults from confirmed printer requirements.

For ordinary printed posters, use **300 DPI and 3 mm bleed per edge as starting defaults** when no provider specification is available. Confirm appropriate safe margins separately. Large-format resolution depends on final size, production method, and viewing distance; provider requirements override these defaults. For digital-only work, prioritize exact pixel dimensions, intended crop, file format, color profile, and file-size needs; omit print bleed and crop marks.

Read [references/output-specs.md](references/output-specs.md) for dimension conversion, effective image resolution, color decisions, format selection, and output verification. Use standard paper sizes or custom dimensions as the brief requires, not a single preset for all projects.

## Verify Affinity capabilities

Discover available MCP tools, application version, allowed file roots, live document/export documentation, and actual export presets. Use installed `affinity` operational guidance if available. Verify which settings are writable, inherited from the document, controlled by a preset, or available only through the UI. Never invent export flags, font-embedding controls, PDF/X support, or preflight APIs.

Some SDK versions expose export preset and area selection without independent controls for bleed, crop marks, profiles, font embedding, or transparency. In that case, use supported document settings and documented presets, then inspect the result. For requirements the API cannot reliably express, explain the exact manual UI step or pending production check; do not claim compliance from a preset name alone.

## Prepare nondestructively

- Preserve the original editable master. Make a separately named production copy when color conversion, changed page geometry, or output-specific adjustments would alter an existing client document. Never overwrite an existing document or export without permission.
- Keep text live, vector shapes editable, images on separate layers, related elements named/grouped, and source assets intact. Use nondestructive masks and adjustments where supported; avoid unnecessary rasterization and never flatten the entire design.
- Confirm final trim dimensions and orientation. Extend intended edge-to-edge backgrounds/images through the bleed. Keep essential text and logos inside the agreed safe area; bleed and safety are different requirements.
- Evaluate effective image resolution at final placed size, including enlarged crops. Increasing the document's DPI metadata does not add image detail. Report inadequate assets instead of presenting upsampling as recovered detail.
- Choose RGB or CMYK and the ICC profile for the destination. Avoid blind CMYK conversions or assigning a different profile as though it converted colors. Preserve the source version and inspect color changes when conversion is required.
- For graded composites, compare the production derivative with the approved master after profile conversion and export. Check skin, saturated brand colors, shadow detail, smooth lighting/shadow falloff, grain, and mask edges. Preserve the creative grade; apply output-specific compensation only where supported and needed for the destination, then inspect it. A successful conversion does not prove the grade survived visually.
- Check font availability and embedding permissions. Report missing fonts and embedding restrictions. If an outlined output is specifically required, make a separate derivative and retain the live-text master.
- Handle transparency according to the chosen format and provider. A required export-stage transparency reduction is different from flattening the editable source; inspect affected areas for seams or appearance changes.

## Export and preflight

Choose only a supported format/preset and the intended page, artboard, spread, or region. Use PDF or PDF/X for suitable print delivery, SVG for suitable vector delivery, PNG for appropriate lossless/transparency needs, and JPEG for suitable photographic outputs. Do not assume these formats preserve Affinity's native editability.

Add crop marks only when requested by the production specification. Use verified export/UI controls where available. If separately drawn marks are necessary, place them on a distinct production layer outside the bleed with correct offsets and export bounds, then verify the resulting PDF boxes and dimensions. Do not draw marks inside the artwork or assume document bleed settings are automatically exported.

Check actual export records, warnings, output paths, dimensions, page count, color/profile, font embedding, image resolution, clipping, transparency, bleed/trim boxes, and marks as applicable. Inspect the rendered export as well as the Affinity document. Use an available appropriate PDF inspection/preflight tool or the application's supported UI; explicitly mark checks that cannot be performed as pending. A saved file or a successful export response is not proof of print readiness or PDF/X conformance.

Correct supported defects and re-export under a distinct name as needed. Hand off the editable native master plus requested outputs, the confirmed/assumed specification, inspected checks, and remaining limitations. Use `affinity-design-review` for wider design QA when relevant and available; it is optional.

If direct Affinity automation is unavailable, provide a clearly labeled editable fallback or production specification with precise manual export steps. State that native saving/export or preflight was not performed. Never replace the master with a flattened generated image or declare an unverified file print-ready.
