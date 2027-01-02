---
name: affinity-typography
description: "Choose, compose, and refine editable typography in Affinity for display, editorial, poster, and marketing layouts, including font availability, spacing, hierarchy, and viewing-distance checks."
---

# Affinity Typography

Create readable, expressive typography whose character and hierarchy fit the brand, content, medium, and viewing conditions. Keep the text usable for later manual editing.

## Inspect content and fonts

- Read the exact copy, language, brand rules, canvas dimensions, output medium, and expected viewing distance. Inspect existing text objects and supplied references before changing their type system.
- Discover available Affinity MCP tools and read the live text, font, and layout documentation before automation. Use installed `affinity` operational guidance when available; verify exact identifiers, units, and supported attributes rather than guessing API names.
- Inventory the document's requested fonts and the fonts actually available to Affinity, including weights and glyph coverage. Where the SDK requires PostScript identifiers, resolve the installed face rather than guessing from a family display name. Installed availability alone does not establish licensing or embedding rights.
- Use available fonts with an appropriate known license for the requested use. Report missing faces and weights explicitly. Offer suitable alternatives with their effect on layout; do not silently substitute, invent a license, download fonts, or purchase them as an implied part of formatting. Respect an already authorized alternative.

## Build a type system

Choose families for their letterforms, proportions, tone, and language coverage. Pair fonts through complementary roles or build hierarchy within a versatile family; do not require two fonts when one works. Match the system to brand personality, from restrained editorial or luxury work to expressive display or playful campaigns.

Define roles such as headline, subhead, body, caption, and call to action using a coherent set of sizes, actual weights, leading, and spacing. Avoid a collection of unrelated sizes or making every level bold. Use real font weights and width variants where available rather than synthetic bold or horizontal scaling as a substitute.

- **Scale and distance:** Judge headlines and key details at realistic display size. Larger physical posters and more distant viewers need larger readable forms and a simpler reading sequence; do not blindly scale a social layout or apply one point-size minimum to every poster.
- **Spacing:** Use kerning to fix local pairs, tracking for the rhythm of a run, and leading for comfortable lines. Inspect actual glyphs and word spaces. Do not prescribe identical tracking or leading to every family, script, or size.
- **Line composition:** Make breaks support meaning and shape. Avoid awkward isolated words, broken dates or prices, distracting hyphenation, and overly long dense lines. For ordinary Latin body copy, roughly 45–75 characters per line can be a starting test, not a rule for headlines, labels, other scripts, or distant-view posters.
- **Optical alignment:** Check cap height, punctuation, rounded-letter overshoots, baselines, margins, and perceived centering. Apply small optical adjustments when mathematical alignment looks wrong.
- **Contrast:** Evaluate weight, size, foreground/background color, and variation in imagery behind text. Prefer a deliberate crop or local background treatment over indiscriminate shadows and outlines. Apply numerical accessibility requirements when relevant to the actual medium and brief.
- **Display versus reading text:** Allow expressive display type where it remains intentional; use stable rhythms and clear navigation for editorial passages. Preserve emphasis, punctuation, and specialized notation accurately.

## Execute without sacrificing editability

Work on the user-identified document or a new task document. Save an independently named editable copy before changing an existing client file; never overwrite it without permission. Keep native text objects and text frames live, vector shapes editable, images separate, and related elements meaningfully named and grouped. Preserve original assets and use nondestructive treatments where supported. Never flatten the entire layout.

Use native paragraph/character styles and linked frames where verified and useful; otherwise maintain a concise type specification and consistent editable objects. Confirm the API's measurement units. When its sizes are in document pixels, convert points using `pixels = points × document_DPI / 72` rather than assuming points equal pixels.

Check shaping, bidirectional text, ligatures, language coverage, and variable-font or OpenType controls against the actual application version. Do not invent unavailable controls. If a workaround preserves appearance but makes normal text editing difficult, disclose that tradeoff and retain the original logical text separately. Never silently outline or rasterize text to hide a missing font or shaping limitation. If outlined export is specifically required, create a separate output while preserving the editable master.

## Verify and deliver

Inspect the actual rendered document at whole-layout scale, intended reading size, and close detail. Check glyph substitution, spacing, line breaks, text contrast, spelling, punctuation, frame overflow, hidden text, and clipping. Compare source text with live text content and inspect frames or overflow indicators when supported; a screenshot alone cannot prove that no overset text exists.

Save the editable result and report fonts used, missing or unresolved fonts, important type roles, and any editing limitations. `affinity-branding`, `affinity-reference-analysis`, and `affinity-design-review` can help when their specialties are needed, but are optional.

Without Affinity automation, clearly label an editable fallback such as SVG text plus a type specification and assembly steps. State which features need manual verification after import. If no render can be inspected, report that limitation instead of claiming the typography has been visually checked.
