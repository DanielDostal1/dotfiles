# Layout decisions

Pick only the relevant case. Keep the app's visual vocabulary. Component names suggest things to look for in the installed version.

## Product page or editorial story

A bookshop has one spread from a new edition, a title and an order link. Let the spread set the proportions of the opening. Align the title and ordering details to the edges of the printed columns. Let the next section resume that measure. One image can carry the composition without a gallery. With no art, set an actual excerpt at reading size and use the title and margin for identity.

At narrow widths keep title, spread and action in reading order. Preserve the gutter of the book; a crop that loses one page changes the subject. Reserve the image's aspect ratio. Give meaningful images useful alt text, decorative ones empty alt text. Avoid text over a photograph unless contrast holds at every crop.

## Public service without photography

For a ferry with a printed timetable, borrow the timetable's alignment: destinations down one edge, departure times in strong tabular figures, service exceptions next to the affected sailing. Let a route's actual sequence of stops set the reading order. On a phone, put each exception below its departure. Skip distressed paper textures and tiny ticket lettering that make times harder to read. Show published schedules as published; a “next departure” marker needs reliable date, service and time-zone data.

## Shell, navigation and dashboard

Reuse `AppShell` if present. Keep location, current filters and key actions legible when the sidebar changes. Collapse navigation at the first collision, using a labelled trigger and a drawer. On close return focus to the trigger; after navigation follow the app's route focus convention. Test a long active destination and a short viewport with the keyboard open.

For an operations dashboard, ask which number changes today's decision. Put it beside the relevant trend or exception list. Align comparable scales and label units and periods. Let the primary region occupy the width it needs before adding columns. Give charts a readable summary or equivalent data; hover alone cannot carry the values.

## Queue or comparison table

Scanning for one item? Give the record title a flexible column and the next action a stable edge. Put secondary metadata below the title when space runs out. Keep identifiers visible for otherwise identical names. Prevent a long email from widening its flex or grid track (`min-inline-size: 0`; allow breaks where necessary).

Comparing across rows? Keep a semantic `Table` or the existing grid. Align quantities by the end edge, retain headers and units, expose sort state and keep row actions accessible. Contain overflow in a labelled keyboard-scrollable region. Never silently remove columns. Keep one usable set of controls across breakpoints.

Try two names with the same long prefix. Filter, inspect, act and return. Confirm the right record was changed, filter and scroll survived, and focus has a sensible destination if that row disappeared.

## Settings, form or dialog

Use the app's field components, a `Stack` for one reading path and a wrapping `Group` for actions. Bound the reading width on desktop. Pair fields only when people use them together. Keep units, required information and examples close to the label. Prefer inline editing for short frequent changes; preserve the existing interaction for a polish request.

For a `Modal` or `Drawer`, name it, check initial focus, focus containment, close behavior and focus return. Leave room for errors and the software keyboard; sticky actions must not obscure the last control. Respect unsaved-change safeguards.

For a full form flow, use a safe fixture. On invalid submission, focus the first invalid field or a linked error summary. Verify the associated error, correct it by keyboard and try a failed save. Preserve edits and prevent duplicate submissions. Confirm success without depending on a transient toast.

## One decision across screens

Suppose selected rows, current navigation and keyboard focus all use the same blue fill. These answer different questions: **which items**, **where am I**, **what gets the next keystroke**? Use the app's selection surface plus a check, location treatment plus current-page semantics, and a focus ring that survives both surfaces. Try a focused selected row in dark mode, then a focused unselected one. Keep this change local if only the queue is in scope.
