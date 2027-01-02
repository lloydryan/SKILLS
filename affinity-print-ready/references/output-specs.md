# Output decisions and verification

Read for print or digital production choices. The provider's actual requirements override starting defaults; use the current platform specification when one is relevant and available.

## Dimensions and image resolution

- Record whether a size describes the finished trim, artwork plus bleed, page, spread, or digital pixel canvas. Keep orientation explicit. Choose the requested standard paper size or a measured custom size; for example, A4 trim is 210 × 297 mm and A3 is 297 × 420 mm.
- Convert with `pixels = millimetres / 25.4 × DPI` and `inches = millimetres / 25.4`. Round raster dimensions deliberately and retain exact physical trim dimensions in the native document when supported.
- For bleed on every edge, total artwork width/height adds twice the bleed. A 3 mm bleed is not a 3 mm safe margin. Keep essential content sufficiently inside trim according to the job specification.
- Effective image PPI is usable source pixels divided by the placed size in inches for each axis. Evaluate the source region actually used after cropping; enlargement reduces effective PPI. Use the weaker axis when assessing a distorted placement, and fix unintended distortion.
- Document DPI, a raster image's effective PPI, and a printer's device DPI describe different things. 300 DPI document setup is a common standard-poster starting point, not proof that every placed asset has adequate detail. Large-format requirements vary with final size and viewing distance.
- For digital output, exact pixel dimensions and export scaling govern clarity. Changing DPI metadata alone does not improve the displayed pixels. Adapt layout for each aspect ratio rather than stretching the whole composition.

## Color and profiles

For screen graphics, use an appropriate RGB output profile, commonly sRGB when the destination expects it. Confirm the actual destination requirement rather than applying a print profile. For print, use the provider's requested RGB/CMYK workflow and ICC profile; a printer may prefer profiled RGB input for conversion in its own workflow. Do not hardcode a generic CMYK profile for all clients.

Distinguish **assigning** a profile, which changes how existing numbers are interpreted, from **converting** into a profile, which changes numbers to preserve appearance within the destination gamut. Inspect significant conversions and use soft proofing only when actually supported and available. Label a screen proof as a simulation, not a contract proof. Apply total ink limits, black generation, overprint, and spot-color requirements only from a verified production specification and supported controls; small text often needs a different black treatment from large solid areas.

For graded photography and composites, preserve the creative master and compare the actual output with it in an appropriate color-managed view. Watch for gamut shifts in saturated colors, skin hue changes, blocked shadow detail, highlight clipping, banding in smooth shadows/atmosphere, and altered blend-mode or mask edges. Keep any necessary output compensation separate from the source grade and tied to that destination. Inspect at final reproduction scale as well as close detail: fine ink wear or grain can merge, disappear, or become distracting after scaling/compression. A screen comparison cannot certify physical print color without the relevant proofing conditions.

## Choose a format

| Output | Appropriate use and checks |
|---|---|
| Native Affinity document | Editable master with live text, vectors, images, and supported nondestructive structure. Preserve this even when deliverables are flattened exports. |
| PDF | Print or digital delivery according to its settings. Verify page/trim/bleed geometry, profiles, fonts, resolution, and transparency. A PDF is not the native editing master. |
| PDF/X | Use the exact variant accepted by the provider and actually supported by the application. PDF/X-1a generally requires restricted output color and flattened transparency; PDF/X-4 can retain live transparency and color-managed content. Confirm provider requirements and validate actual output instead of assuming a preset guarantees conformance. |
| SVG | Vector distribution or an explicitly labeled editable fallback. Check live text/font dependencies, linked or embedded images, viewBox/bounds, effects, and actual Affinity import behavior. Avoid a flatten preset when editability is needed. |
| PNG | Lossless raster graphics and transparency where appropriate. Verify dimensions, profile, alpha edges, and clipping; it does not retain native layers. |
| JPEG | Photographic or compact opaque raster delivery. Verify compression artifacts, exact dimensions, color, and the chosen background because JPEG has no alpha transparency. Avoid relying on it for tiny type or fine vector detail. |

For the differences between PDF/X variants, consult the [PDF Association's technical requirements](https://pdfa.org/technical-side-and-requirements-of-pdfx/). PDF/X conformance alone does not establish adequate image resolution or bleed for a particular print job; those require the provider's additional quality requirements, as explained in [PDF/X-Plus](https://pdfa.org/further-quality-requirements-pdfx-plus/).

## Output verification

Inspect the actual exported file and record evidence separately from planned settings:

- Correct file type, filename, export region, dimensions, orientation, and page count.
- Correct trim and bleed boxes, artwork extending through bleed, safe content placement, and requested marks outside the bleed; verify boxes in a capable PDF inspector when applicable.
- Actual embedded/output profiles and color spaces where required, rather than assuming the document's profile proves the exported profile.
- Font presence/embedding and licensing restrictions, genuine text content, no hidden overflow, no substituted glyphs, and no clipped copy.
- Effective resolution, clean masks and edges, correct transparency, no unexpected export rasterization, and acceptable compression.
- Export warnings/errors and any applicable PDF/X validation. An export marked successful may still carry warnings.
- Editable master preserved independently from the production derivative, with source assets and useful layer structure intact.

Mark uninspectable properties pending and identify the tool or manual check needed. Never present metadata inspection as a visual proof or a rendered preview as proof of hidden PDF properties.
