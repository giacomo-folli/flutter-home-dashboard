# Project memory

## Product intent & audience

- Flutter smart-home control app: dashboard of device toggles with greeting header and device-visibility settings.
- Audience: homeowners wanting quick, glanceable device control; simplicity valued over feature depth.

## Brand personality & voice

- Calm, minimal, "quiet confidence"; friendly microcopy (e.g., "Your home").
- Avoid clutter, fake elements (removed placeholder profile pic, empty menu items), or duplicative controls.

## Visual design & UX direction

- Inter typography; soft grey backdrop with white cards.
- Palette extracted to a shared `palette.dart` file (prevents cross-file constant duplication).
- Device cards flip to dark "ink" when on; state shown as text plus animation.
- Built-in Material icons only (removed mismatched image assets).
- Single settings entry (gear icon → bottom sheet with device visibility checkboxes, "Done" applies instantly); no drawer/menu duplication.
- Time-based greeting header + "X of Y on" status card with sun/moon icon replaces popup welcome + online counter.
- Prefer smooth, subtle toggle animations; consistent spacing; no harsh dividers.

## Decisions, constraints & rationale

- Direction: refactor existing features for clarity/usability only — no new complex features.
- Removed old welcome popup, duplicate menu/info buttons, unused `toast` package, unused icon assets, and a system-UI helper.
- Verification via Flutter analyzer + widget test; no browser preview available, so visual confirmation is deferred to the user.
- Test updated to reflect renamed device label ("Air con").
- Pre-existing "npm can't find package.json" terminal error is irrelevant noise (Flutter app, not Node).

## Open questions & assumptions

- User hasn't yet visually confirmed the new design direction (color contrast, card flip aesthetic).
- Dark-mode theming not yet addressed (light `ColorScheme.light` currently in use).
- Device set/labels may change; visibility settings currently not persisted (assumed session-only).