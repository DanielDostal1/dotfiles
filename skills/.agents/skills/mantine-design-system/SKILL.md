---
name: mantine-design-system
description: Design, polish or review React pages built with Mantine. Use for visual hierarchy, typography, responsive composition, dashboard density, accessible states, and consistent design systems across screens. Skip logic-only fixes, isolated API questions and preset imports.
---

# Mantine design system

Start with a decision: **Who needs to see what, and what should they be able to do next?** Give that information the strongest position, the clearest type and enough room at the narrowest width.

## Set the boundary

The brief and task mode govern every section and reference:

- **Review:** no edits. Rank observed problems by impact. Give the location, evidence, consequence and smallest fix. Distinguish suspected issues from observations.
- **Local polish:** inherit the design. Change and check only the affected layout, states and nearby breakpoints. Skip unrelated redesign and system work.
- **Page or redesign:** compose from the content. **Design system:** establish roles across actual consumers. For a proposal, deliver the design without editing code.

Inspect only what the change needs: project design notes, provider, theme, shared components or a sibling screen. Before using Mantine APIs, check the target workspace's resolved `@mantine/core` version (including prerelease). Confirm needed props, slots and variables in that build; it takes precedence over other-version guides. Preserve interactions, copy, routing, permissions and data unless the brief changes them.

Follow established or explicitly requested art direction. When Hallmark is in use, translate its choices into the project theme. On existing designs use Hallmark only by request. Use `mantine-theming` for theme generation and relevant specialists for complex controls when compatible. Avoid expanding the scope to match another skill's workflow.

## Compose

For substantial designs, consider two arrangements of the same material before implementing one. Change reading order, proportion or interaction. Choose by task clarity, character and resilience at small widths. Build alternatives only when requested.

- **Public or editorial:** let a real asset, type treatment or structure from the subject carry the page. A concert program could line up by time; a print archive by specimen and caption. If changing the nouns and photo could sell anything, revisit the composition. Protect the focal point when cropping and keep essential text live. Work from supplied facts and functionality. Never invent claims, numbers, reviews or product capabilities.
- **Operational:** let alignment and density do the work. Put the object and current scope near its action. Show useful rows early. Give the busiest realistic row breathing room. Remove repeated cards, decorative icons and summaries that push the work down.
- **Mixed:** separate exploration from commitment. A striking introduction can lead into a quiet, predictable booking form. Keep context visible at the transition.

For substantial page work, consult the relevant example in [Layouts](references/layouts.md). Use its reasoning, vary the result.

## Make the choices reusable

For a system request, use [From brand to working controls](references/system.md). Compare representative screens. Derive a recognizable choice from the brand or task, and decide where restraint matters. Map **role → token or component → states → consumers**. Resolve inconsistent treatments while keeping intentional differences. Include a compact specification of colors by scheme, type, spacing, component variants, states and exceptions in the handoff or requested design document.

| Choice | Starting point when the product has no rule |
|---|---|
| Type | Separate semantic heading level from appearance. Distinguish title, section, body and supporting text. Use a readable body face, 60–75 characters for long prose, tabular figures for comparable amounts. Verify loaded weights and language coverage. |
| Spacing | On the theme scale try `xs` for closely paired items, `sm` between controls, `md` for group padding, `xl` between sections. Align key edges. Gain density by removing repetition before shrinking controls. |
| Color | Use the brand accent to guide action. Reserve status colors for meaning; pair with text or shape. Map canvas, panel, text, secondary text, border, focus and selection to scheme-aware roles. Check dark surfaces separately, including open menus. |
| Shape | Group with space first, dividers for related rows, panels for independent regions. Share a radius family. Save elevation for actual layers. |
| Motion | Show what changed and where it went. Keep frequent actions immediate, focus visible throughout and reduced-motion paths complete. |

Prefer the product's shared component, then a Mantine primitive and its public props, then scoped styling. Use CSS modules where established, `className` for the root and documented `classNames` slots for inner parts. Put layout on the container. Avoid generated selectors, a second provider, a parallel token set or a wrapper for a single instance. No unrequested upgrades, libraries or global restyles.

## Make it hold up

1. Keep the primary task reachable on touch and keyboard. Use named controls, visible unobscured focus, logical order and status beyond color. Aim for 44 CSS px touch targets where feasible. Preserve distinguishable identities at zoom; let text wrap or expose full details without hover. Keep horizontal scroll local to genuinely two-dimensional content.
2. Cover relevant pending, empty, filtered, error, disabled and success states. Keep inputs on failure and announce important updates. For a flow, exercise a whole path including recovery and where focus lands. Use safe fixtures for writes.
3. Run relevant project checks. Inspect the result at 320 CSS px, across the layout transition, on desktop and at 200% zoom. Try long translations and both sparse and crowded data. Check supported schemes, hover, selection and focus. Measure contrast on actual backgrounds: 4.5:1 normal text, 3:1 large text and essential control cues.
4. Compare the rendered result with the brief and a sibling screen. Can you spot the task before the decoration? In implementation work fix the biggest in-scope problem, then recheck. Report the key decision, changes and actual verification limits. If rendering is unavailable, label the review static.
