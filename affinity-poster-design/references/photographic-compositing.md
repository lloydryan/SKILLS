# Photographic grading, lighting, and compositing

Read when integrating or refining photography in an Affinity layout. Apply the parts the composition needs; this is not a mandatory effects stack. Use the installed application's actual capabilities and live SDK documentation for execution rather than treating these design principles as API names.

## Decide what should match

Inspect the reference before choosing a palette or grade. Identify the mood, visual identity, intended focal point, skin treatment, contrast, and whether depth is photographic, graphic, or deliberately surreal. A sports montage can use independent portrait crops and graphic shadows without claiming to depict one physical scene. A realistic scene needs consistent perspective, scale, illumination, and receiving surfaces. Do not force realism onto an intentionally stylized reference.

Inspect the original sources and a baseline render of an existing composition. Note crop boundaries, usable resolution, lens/perspective differences, clipped channels, existing retouching, and embedded color profiles. A flattened reference cannot reveal its original adjustment settings. Choose an attainable match from visible relationships; do not invent missing hair, anatomy, or recovered image detail to hide asset limits. Preserve the user's approved layout during refinement.

## Read the light before changing it

Infer the primary light's direction, elevation, intensity, temperature, and hardness from facial highlights, form shadows, specular reflections, and existing cast shadows. Note secondary/fill light, ambient illumination, and reflected environmental color where visible. Mark uncertain inferences; a single image rarely proves an exact light position or numeric temperature.

Compare the source light with the intended background or montage. Distinguish a correctable exposure/temperature mismatch from a fundamentally opposing light direction. Prefer a compatible asset or a limited local correction over aggressive relighting that destroys facial modeling. Add highlights, rim light, glow, reflections, or bounced light only where a source, material, or reference treatment justifies them. A red background alone does not justify painting every skin highlight red.

## Grade the individual photographs

Inspect color management before adjusting appearance. Assigning a different profile is not a grading technique. Keep approved logos and palette swatches outside photographic adjustments unless their treatment is explicitly part of the direction.

Use only the controls needed, commonly in this order of diagnosis:

- Correct white balance/tint and exposure against plausible neutrals and skin, allowing for intentionally colored light. Do not neutralize a reference's deliberate warm or cool atmosphere.
- Match black/white points and midtone response with Levels or Curves where available. Protect useful shadow detail and highlights; global contrast should not turn clothing into featureless black or erase facial modeling. Clipped source information cannot be restored by moving a slider.
- Use HSL, Color Balance, selective curves, or other supported adjustments for saturation and highlight/midtone/shadow color relationships. Match temperature and tonal range with the environment while retaining natural skin unless the reference calls for stylization. Different complexions and lighting do not need identical RGB values.
- Use masked local adjustments for uneven faces, arms, or clothing when a global change would damage a correctly exposed area. Match the perceived result across subjects rather than copying identical numerical settings.

Keep these adjustments live and scoped to the intended image where supported. Use live filters for component-specific blur or sharpening when available, preserving editable filter settings and masks. A shared finishing grade can unify an already balanced set; it cannot replace individual corrections. Avoid generic cinematic presets, oversaturation, artificial HDR, crushed blacks, or excessive sharpening used to simulate integration.

## Refine edges without erasing the photograph

Choose edge behavior by material: fine hair can be partially transparent; opaque clothing normally needs a firmer boundary. Inspect at actual pixel scale against the final background and, when useful, a contrasting temporary backing. Refine local halos, background spill, lost strands, and over-cut fabric instead of feathering the entire silhouette uniformly. Confine color decontamination to affected edges; preserve original skin, hair texture, and opaque interiors.

Keep originals intact and retain editable masks. If an edge correction requires a raster derivative, preserve the untouched source and disclose the derivative's role. Preserve facial identity and natural physical characteristics; do not reshape anatomy to make a crop fit.

When a source must dissolve into a graphic background, build an irregular, material-appropriate transition with controlled local coverage, fine ink breakup, or a purposeful overlap. A perfectly straight fade, repeated oversized holes, scalloped erosion, or a broad color veil over skin can expose the mask. Match the texture scale to the reference and final output. Distress should not erase eyes, jewelry, important clothing, or essential type. A hard source crop may require a different asset or an authorized reframing rather than more feathering or smoke.

## Choose the shadow that explains the relationship

First decide whether the shadow describes a physical scene or graphic layering. Do not add a ground shadow beneath a floating portrait crop or a uniform dark halo around every cutout. A restrained layer shadow can suit a paper collage; it does not establish realistic contact with a floor.

| Shadow role | Construction and checks |
|---|---|
| Contact | Concentrate a small, dense shadow where an object actually meets a surface. Keep the contact location aligned with the source and soften/fade it away from contact. No contact means no invented contact shadow. |
| Cast | Project the subject away from the light onto a visible receiving plane. Shape or transform a separate masked shadow for that plane's perspective, geometry, and occlusions; a copied drop-shadow silhouette usually cannot describe all of these. |
| Form | Respect the light-to-dark modeling already on the face, body, and clothing. Use restrained local adjustments when necessary; do not paint an offset silhouette as a substitute for form shading. |
| Ambient occlusion | Darken genuinely occluded contacts, creases, or close overlaps locally. An outline around exposed edges is not ambient occlusion. |

Check direction against the existing light and shadows. A light's size and distance determine its apparent size; larger apparent sources create softer edges. Extended sources typically produce broader penumbrae as the object separates from the receiver. Do not apply one blur radius everywhere. Match opacity, falloff, and shadow color to ambient illumination and the receiving material; avoid both pure-black default blobs and arbitrary colored shadows. Preserve texture beneath the shadow through an appropriate supported blend mode and mask. Keep constructed shadows and their source relationships editable. Prefer manual construction when scene geometry requires it; a simple layer effect is adequate only when its appearance fits the graphic or physical relationship.

## Build depth and finish selectively

Use occlusion, purposeful overlap, contact cues where applicable, and selective tonal separation before adding atmosphere. Prevent an underlying pale arm or bright background from showing through a broken mask where it reads as a halo. Match photographic sharpness, grain scale, and texture across components without blurring identities or degrading every asset to the weakest source. Preserve a high-quality master; increased DPI metadata does not create detail.

Use atmospheric contrast loss, haze, or smoke only when distance, illumination, or the reference motivates it. Keep atmosphere separately editable and respect front/back ordering. A blanket foreground overlay often weakens depth and hides defects rather than integrating them. For distressed editorial work, distinguish paper wear, printed-ink loss, and photographic grain; vary them by material and location instead of covering everything with equal noise.

## Review the actual composite

Render and inspect after each major grading, masking, lighting, or shadow refinement. Compare the complete composition with the baseline and supplied reference at comparable scales, then inspect faces, hair, clothing, contacts, overlaps, and lower transitions closely. Check skin, highlight/shadow detail, light direction, shadow geometry and softness, perspective, proportions, edge spill, grain, and sharpening. Inspect the actual export too; settings and successful tool calls do not prove the appearance.

Correct meaningful visible problems and inspect the updated result again. Stop when further changes add no material value or source, tool, or access limits block improvement; state those limits instead of manufacturing confidence. Verify the native structure separately: original sources, live adjustments, masks, layer scopes, enabled effects, editable lighting/shadows, and unchanged identity/proportions. If a render cannot be inspected, visual approval remains pending.
