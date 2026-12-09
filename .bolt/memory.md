# Project memory

## Product intent & audience

- Flutter smart-home control app: device dashboard plus a routines tab for time-based automations (e.g., lights off at midnight).
- Audience: homeowners wanting quick, glanceable device control; simplicity valued over feature depth.
- Explicitly a learning app, not for production — favors simple, local-only solutions over backend infrastructure.

## Brand personality & voice

- Calm, minimal, "quiet confidence"; friendly microcopy (e.g., "Your home").
- Avoid clutter, fake elements, or duplicative controls.

## Visual design & UX direction

- Inter typography; soft grey backdrop with white cards; palette in shared `palette.dart`.
- Device cards flip to dark "ink" when on; state shown as text plus animation.
- Built-in Material icons only; smooth subtle toggle animations; consistent spacing; no harsh dividers.
- Bottom tab bar with "Home" and "Routines" tabs.
- Settings via gear icon → bottom sheet with device-visibility checkboxes; "Done" applies instantly.
- Time-based greeting header + "X of Y on" status card with sun/moon icon.
- Routines list: cards showing time, name, and effect; per-routine toggle (pause/resume); delete with confirmation. Creation via sheet (name, time, on/off, lights-only vs all).

## Decisions, constraints & rationale

- Refactor-for-clarity direction: removed old welcome popup, duplicate buttons, unused `toast` package/icon assets; no new complex features beyond requested routines.
- Device state lives in a shared store so Home and Routines act on the same devices.
- Routines stored on-device (local persistence, survives restarts). Supabase was removed entirely (deps, config, `.env` asset) after it caused silent save failures — user chose local storage since the app is for learning, not production. If cross-device sync is ever needed, Supabase can be reintroduced.
- Routine execution: enabled routines whose time has passed apply once per day, only while app is open (no background execution on phones).
- Verification via Flutter analyzer, widget test, and full web build; visual confirmation deferred to user.

## Open questions & assumptions

- User hasn't visually confirmed the design direction (color contrast, card flip, new tabs).
- Dark-mode theming not yet addressed (light `ColorScheme.light` in use).
- Routine targets limited to on/off × (lights only vs all devices); user may want per-device or grouped targeting.
- Routines only run while app is open — user may expect always-on automation.
- Routines are now per-device only; no sync across devices.