# From brand to working controls

Use this for cross-screen design work. Keep the system as small as the brief allows.

## Find the family resemblance

Collect a dense view, a simple view and an overlay if available. Compare the same jobs side by side: headings, primary actions, fields, selection, feedback. Look for unexplained differences in computed appearance, including defaults inherited from shared components. Preserve intentional differences: a toolbar and an onboarding step can share a button hierarchy at different sizes.

Translate a subjective brief into two or three observable choices. For example, “warm and precise” might mean a warm neutral canvas, slightly rounded fields and tightly aligned numbers. Apply warmth to surfaces and shape, precision to spacing and type. Test beside the real logo and longest label. Avoid adding a font, tint or gradient for every adjective.

## Assign ownership

| Decision | Where to put it | Check |
|---|---|---|
| Type scale, spacing steps, radius family, primary palette | Existing Mantine theme | Confirm the loaded font includes the weights and glyphs used. Inspect line wraps and control heights. |
| Semantic color shared across components | Existing scheme-aware token. Add an alias in the existing theme or variable resolver only when the role needs independent control. | Compare actual foreground/background pairs in each supported scheme, including hover and focus. |
| Same treatment everywhere a component appears | Existing component defaults or styles in the theme, after checking consumers | Preserve behavior props, variants and local overrides. Include a menu or dialog mounted outside the page container. |
| Repeated business pattern, e.g. a ticket status | Shared product component, with label and meaning together | Can you understand it without color? Does it fit in a row and a detail view? |
| A single route's grid, crop or reading width | Scoped route styles | Other routes stay unchanged. |

For example, `--mantine-color-text` and `--mantine-color-body` are candidates for the default text pair. A build exposing `--mantine-color-surface-panel` and `--mantine-color-border` may already have the panel roles you need. Confirm the declarations and overrides in this app; don't paste unavailable variables into an older project. A token name doesn't prove sufficient contrast.

## Prove one slice first

Use a real primary action beside a secondary action, a field with help and an error, and a selected item with keyboard focus. Inspect them inside actual screens or existing stories; no permanent showcase route is required. Check at least one consumer that should look unchanged. If a global edit breaks it, narrow ownership before adding exceptions.

Carry the verified decisions through the requested scope. Remove only displaced overrides you own. For a design specification, deliver concrete values or existing token names, the affected components and state differences. For implementation, summarize shared changes and deliberate local exceptions. Label inferred choices and missing evidence.
