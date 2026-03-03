# Migration Tickets

## T0 - Analysis / Spec / Tooling Skeleton (current)
- Scope: React read-only analysis, migration docs, regression-tool folder skeleton.
- DoD:
  - `MIGRATION_RULES.md`, `MIGRATION_SPEC.md`, `MIGRATION_TICKETS.md`, `MIGRATION_LOG.md` created/updated.
  - `tools/visual_regression/README.md` and base folders created.
  - No UI implementation in Flutter yet.
  - React dirty check is empty.
- Out-of-scope: Flutter app init, widget implementation, package install.
- Verify:
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## T1 - Flutter Skeleton + Assets + Design Tokens
- Scope: initialize Flutter project structure, add design-system tokens, import fonts/icons/images, add routing skeleton.
- DoD:
  - Route graph stub matches React path list 1:1.
  - Font/token definitions compile and are consumable by widgets.
  - Asset manifest complete and deterministic.
  - No UI parity claim yet.
- Out-of-scope: complete screen implementation.
- Verify:
  - `flutter pub get && flutter analyze`
  - `flutter test`
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## T2 - Representative Card Diff=0 (RecommendationCard)
- Scope: migrate one representative card with full variant/state parity.
- DoD:
  - `RecommendationCard` variants and interactions are 1:1.
  - State captures: normal/hover/active/disabled + completed stamp state.
  - Pixel diff report for card states is zero.
- Out-of-scope: full screen parity.
- Verify:
  - `flutter test test/golden/recommendation_card_test.dart`
  - `npm run dev` + Flutter run + screenshot comparator
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## T3 - One Core Screen Diff=0 (routing included)
- Scope: migrate one core screen (initial target: Home daily tab path `/`) including shell and navigation.
- DoD:
  - Route renders through Flutter router path equivalent.
  - Layout, typography, icons, colors, spacing, shadows match React screenshot at fixed viewport.
  - Pixel diff zero for agreed states.
- Out-of-scope: additional routes beyond chosen screen.
- Verify:
  - `flutter test test/golden/home_page_test.dart`
  - visual compare script under `tools/visual_regression`
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## T4..Tn - Screen-by-screen Expansion (Diff=0)
- Scope: migrate remaining routes one screen per ticket, preserving existing passed goldens.
- DoD:
  - New screen diff zero.
  - No regression in previously migrated screens.
  - Route + state parity maintained.
- Out-of-scope: broad refactor across completed tickets unless regression fix.
- Verify:
  - `flutter test` (all goldens)
  - visual compare batch for completed routes
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## Final - Regression Stabilization / Automation
- Scope: harden screenshot capture and comparator pipeline for repeatable CI/local runs.
- DoD:
  - One-command comparison run for React vs Flutter.
  - Deterministic environment config (viewport, DPR, fonts, animation freeze).
  - Final parity report: all tracked states diff zero.
- Out-of-scope: new feature additions.
- Verify:
  - `tools/visual_regression` full run command
  - final report file generation
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`

## Continuation Master - Coverage-First Replacement
- Scope: ignore visual-regression tuning; complete all React route/feature presence in Flutter.
- DoD:
  - `MIGRATION_INVENTORY.md` complete.
  - `MIGRATION_MAPPING.md` complete.
  - `MIGRATION_MISSING_CHECKLIST.md` unchecked 0.
  - Flutter app routes/actions/forms/dialogs wired for all React routes.
  - `flutter analyze` and `flutter test` pass.
- Out-of-scope: pixel-level visual parity adjustments.
- Verify:
  - `flutter analyze`
  - `flutter test`
  - `git status --porcelain /Users/jeonghunkim/work/condition_note2`
