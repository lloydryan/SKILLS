---
name: frontend-skill
description: Create, redesign, review, refactor, or improve frontend UI/UX for existing or new apps, especially POS, SaaS, admin dashboards, inventory, ordering, management, React, responsive, and business web applications. Use when the user invokes @frontend-skill or asks for frontend/UI/UX work.
---

# Frontend Skill

Use this skill when improving, auditing, creating, or redesigning frontend experiences. The goal is a clean, restrained, professional, accessible, responsive, production-ready interface that feels intentionally designed rather than like a generic AI-generated dashboard.

## Existing Projects

Before making significant UI changes, inspect the existing frontend and preserve its working behavior.

- Understand the framework, routes, components, styling system, design tokens, user roles, business flow, API integrations, and responsive behavior.
- Preserve business logic, API contracts, authentication, authorization, routes, calculations, payment/order/inventory logic, Firebase/backend integrations, and state management unless the user explicitly requests a behavior change.
- Prefer shared components, tokens, and primitives before manually styling individual pages.
- For new frontend projects that require responsive UI, use Tailwind CSS as the default responsive styling system unless the user explicitly requests another approach or the project template/framework already mandates a different styling stack.
- Modify actual relevant files unless the user asks for recommendations only.
- Verify existing workflows still compile and, where feasible, still work.

## Design Philosophy

Make every style choice communicate hierarchy, grouping, state, interaction, elevation, feedback, or brand emphasis. If an effect communicates none of these, remove it.

Avoid automatically:

- putting everything in cards;
- making every dashboard metric equal;
- using giant rounded panels, excessive shadows, glows, neon, glassmorphism, blur, or gradients;
- centering everything;
- using pills everywhere;
- adding nested cards without a real grouping need;
- animating page load or every component;
- adding oversized icons just to fill empty space.

Use whitespace, alignment, typography, and grouping before decoration.

## Hierarchy

Every screen should have one obvious primary purpose.

- Primary: main task, main metric, main action, or most important content.
- Secondary: supporting information and frequent actions.
- Tertiary: metadata, timestamps, helper text, labels, and low-priority controls.

For dashboards, do not default to four identical KPI cards. Give the most important metric stronger size, position, typography, or layout emphasis. Keep supporting metrics subordinate.

Use bento-style KPI composition when a dashboard has multiple metrics competing for attention. The primary KPI should occupy the largest or most prominent area and carry the strongest value treatment; secondary KPIs should be smaller, grouped nearby, and visually quieter. Emphasize what matters most through scale, placement, contrast, and supporting context rather than making every KPI tile the same weight.

## Spacing, Radius, and Surfaces

Use a consistent spacing scale: `4px`, `8px`, `12px`, `16px`, `24px`, `32px`, `48px`. Avoid random spacing values unless geometry requires them.

Use restrained radius:

- `6px`: small controls;
- `8px`: normal controls;
- `12px`: medium panels;
- `16px`: large panels.

Use full pill radius only for circles, avatars, chips, and genuinely pill-shaped controls. Nested corners should preserve geometry; when useful, inner radius is approximately outer radius minus padding.

Use shadows mainly for floating elements: dialogs, dropdowns, popovers, overlays, menus, and genuinely raised panels. Normal grouping usually needs spacing, borders, subtle surfaces, and typography instead.

## Color and Effects

Color must communicate meaning. Define or reuse semantic colors for primary, success, warning, error, destructive, information, selected, and neutral states. Never rely on color alone.

Do not use gradients unless the user explicitly instructs you to use gradient color. When gradients are explicitly requested, use them sparingly and only where they communicate brand emphasis, a focal area, selected state, premium state, or controlled depth. Do not place gradients on every card, button, navigation item, row, or input.

Persistent entities such as users and categories should receive deterministic colors rather than random colors per render.

## Typography and Data

Create a predictable type hierarchy: page title, section title, component heading, body, label, helper text, and metadata. Avoid too many font sizes and avoid making everything bold.

Treat numeric data as structured data:

- Use tabular figures where supported.
- Right-align table columns for prices, totals, percentages, quantities, and measurements.
- Align decimal points in currency and decimal-heavy columns. Prefer tabular numerals plus consistent decimal precision; when exact alignment is required, split integer and fractional parts into separate inline spans or use fixed `ch` widths so the decimal point lands on the same vertical line.
- Use consistent decimal precision and locale-aware formatting.
- Keep currency formatting consistent.
- Compact metric notation is acceptable when space is constrained, but exact values should remain available through a tooltip, detail view, drill-down, or expanded state.

Clearly distinguish missing, zero, empty, unavailable, loading, and error values. Use deliberate placeholders such as `-` or `—` where appropriate instead of unexplained blanks.

## Tables and Responsive Layout

Do not squeeze desktop tables into mobile widths.

On desktop:

- preserve readable important columns;
- right-align numeric columns;
- use dedicated numeric classes for amount, quantity, percent, and measurement cells; avoid centering numeric values in tables;
- keep currency and decimal columns aligned to their decimal point, especially in financial/order/inventory tables;
- maintain intentional density;
- support useful sorting/filtering;
- keep row actions discoverable without permanent clutter;
- ensure hover actions also work by keyboard and touch.

On mobile, redesign the information architecture when needed:

- use two-line rows, stacked information, expandable rows, drawers, bottom sheets, or detail screens;
- move nonessential fields into details rather than deleting them;
- keep explicit tap actions.

Responsive design is not only changing column counts. At each breakpoint decide what remains primary, moves, collapses, becomes scrollable, becomes hidden behind details, or changes interaction pattern.

## Controls, Forms, and States

Buttons should use variants only when needed: primary, secondary, ghost, destructive, icon, or link. Include relevant states: default, hover, focus-visible, pressed, disabled, loading, success, and error.

- Loading must not cause layout shift.
- For submit/payment/create/save actions, disable after first valid activation while processing.
- Re-enable based on the actual result, not arbitrary timers.
- Use server-side duplicate-request or idempotency protection for critical operations where appropriate.

Forms must have visible persistent labels, not placeholder-only labels. Keep input height, padding, border, radius, label placement, error placement, helper text, focus, and disabled style consistent. Validation should explain how to correct the problem. Avoid large ordinary forms inside modals without a good UX reason.

Use modals only for focused decisions or temporary tasks. Good modals have a clear title, short context, obvious primary action, safe cancel path, and predictable close behavior. Use drawers or sheets when preserving underlying context matters. Avoid stacking modals.

## Loading, Empty, and Error States

Use skeletons for page/content loading, spinners for short contained actions, and progress indicators only when actual progress is meaningful. Keep layout stable and keep existing content visible when possible.

Empty states should explain what is empty, why when relevant, and what the user can do next. Avoid decorative illustrations that do not improve the workflow.

Errors should explain what failed, what remains safe, whether previous action was saved, and what the user can do next. Avoid raw technical exceptions for ordinary users and preserve entered form information where possible.

## Accessibility and Motion

Minimum requirements:

- accessible contrast;
- visible keyboard focus;
- keyboard-operable controls;
- semantic HTML where possible;
- meaningful labels;
- touch-friendly targets;
- status not communicated only through color;
- hover behavior has keyboard and touch equivalents;
- respect `prefers-reduced-motion`.

Animation should communicate state change, spatial relationship, progress, causality, or feedback. Keep it subtle and short. Do not animate every card or slow down common workflows.

## Audit Workflow

For significant frontend work:

1. Inspect the application and existing UI patterns.
2. Audit the highest-impact UI/UX issues.
3. Normalize or reuse design tokens for colors, spacing, type, radius, shadows, breakpoints, and motion.
4. Improve shared components before page-specific styling.
5. Improve hierarchy and information architecture; remove unnecessary wrappers.
6. Implement deliberate desktop, tablet, and mobile behavior.
7. Cover missing default, hover, focus, active, disabled, loading, success, warning, error, and empty states where relevant.
8. Check accessibility: keyboard, labels, contrast, focus, and touch targets.
9. Verify business workflows still work.
10. Polish visual details only after functionality and hierarchy are correct.

## Quality Gate

Before considering a screen done, check:

- one obvious primary purpose;
- clear primary, secondary, and tertiary hierarchy;
- consistent spacing, typography, radius, and component treatment;
- bento-style KPI hierarchy when multiple dashboard metrics compete for attention;
- purposeful elevation and restrained gradients/effects;
- proper numeric alignment and formatting, including right-aligned table numbers and aligned decimal points for currency/decimal values;
- responsive tables or mobile-specific layouts;
- distinct missing, zero, empty, loading, and error states;
- visible focus and keyboard/touch accessibility;
- status not color-only;
- duplicate submissions prevented where relevant;
- existing business logic preserved;
- the result feels intentional, not decorated.

When choosing between adding another visual effect and improving hierarchy, spacing, alignment, responsiveness, copy, or state behavior, improve the latter first.
