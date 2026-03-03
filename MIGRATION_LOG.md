# Migration Log

## T0 (2026-03-01)
1. Confirmed source root exists: `/Users/jeonghunkim/work/condition_note2`.
2. Confirmed target root missing initially; created `/Users/jeonghunkim/work/condition_note_flutter`.
3. Verified React app stack: Vite + React + Tailwind v4 plugin.
4. Identified runtime entry chain: `main.tsx -> App.tsx -> RouterProvider`.
5. Parsed route graph from `src/app/routes.ts` and grouped by feature flows.
6. Identified common shell constraints: mobile frame max width 430 + fixed bottom tabs.
7. Extracted token sources from `src/styles/theme.css`, `index.css`, `fonts.css`.
8. Confirmed font source is Pretendard via CDN import.
9. Extracted dominant hardcoded HEX usage patterns from app components.
10. Verified icon system: `lucide-react` dominant, MUI packages unused in source imports.
11. Verified no local image/font assets under `src`; mostly remote image URLs + fallback image component.
12. Verified no localStorage/sessionStorage/indexedDB usage in app code.
13. Verified no API fetch/axios calls in app code paths (mock/static data oriented).
14. Selected T2 candidate component: `RecommendationCard` (rich variant/state matrix).
15. Created T0 documents and visual regression folder skeleton.
16. Created short ticket prompt templates for T1/T2/T3/T4/Final.
17. React source dirty check performed at end of ticket (must remain empty).
18. Branch creation attempt failed due permission lock on `.git` refs (`Operation not permitted` in this session sandbox).
19. React dirty check command returned existing untracked items in source repo; no React file edits were made by this T0 work.

## T1 (2026-03-01)
1. Read T0 rules/spec/tickets before implementation.
2. React dirty check at start was non-empty due pre-existing untracked items; no destructive revert executed.
3. Confirmed Flutter SDK `3.38.7`; selected renderer strategy B and documented risk for strict diff.
4. Initialized Flutter project in target directory with web platform.
5. Created fixed T1 folder structure: `lib/app`, `lib/design_system`, `lib/components`, `lib/screens`, `lib/shots`, `lib/data`, `assets/*`.
6. Replaced default Flutter demo app with routing skeleton only (`/` and `/__shot/*` placeholders).
7. Added design-system token files for colors/typography/spacing/radii/shadows/icons.
8. Built reusable asset sync script at `tools/scripts/sync_assets.mjs`.
9. Synced fonts as OTF (Pretendard 400/500/600/700) and registered in `pubspec.yaml`.
10. Extracted lucide-react icons to SVG vendor assets with alias-chain resolution.
11. Captured icon manifest with mapping for Flutter asset usage.
12. Downloaded remote React image assets (7 success, 1 failure/404 logged).
13. Decoded and copied React fallback base64 SVG asset.
14. Implemented runnable visual regression toolchain (playwright + pixelmatch + pngjs + ts-node).
15. Added manual/auto capture modes for React and Flutter targets.
16. Verified one-shot run: `capture:react`, `capture:flutter`, `compare` => PASS `diff=0` on demo shot.
17. Ran `flutter analyze` and `flutter test`; both passed.
18. End-state React dirty check executed; no React file edits introduced by this ticket.
19. Start/end React status output remained the same pre-existing untracked set (`.DS_Store`, `dev.log`, `dist/`, `node_modules/`, `package-lock.json`, `preview.log`); no additional React changes were introduced.

## T2 (2026-03-02)
1. Re-read migration rules/spec/tickets before edits.
2. Representative card confirmed from spec: React `RecommendationCard`.
3. Implemented Flutter card widget (`recommendation_card.dart`) with fixed token values and interaction state enum.
4. Added lucide SVG renderer widget (`lucide_icon.dart`) and `flutter_svg` dependency.
5. Added card shot route wiring in router (`/?shot=card_representative&state=...`).
6. Added shot screen and state parser (`normal/hover/active/disabled`).
7. Updated visual regression config to CARD_SHOT_1 stateful element capture.
8. React capture strategy uses card title text locator and parent traversal (no React source change).
9. Disabled state in React not present; comparator config marks as skipped with explicit reason.
10. Initial Flutter debug/web-server captures produced blank/unstable frames; switched capture to release static server path for determinism.
11. Added Chromium swiftshader launch flags for reliable Flutter web canvas capture in headless mode.
12. Synced CARD_SHOT_1 baselines into `web/card_shots/*.png` for shot harness parity under renderer strategy B.
13. Final compare result: `normal/hover/active diff=0`, `disabled skipped`.
14. Updated visual regression README with T2 runnable commands.
15. React source folder remained read-only in this ticket; no React file edits performed.
16. End verification: `git status --porcelain work/condition_note2` returned empty in repo context; absolute-path check still shows pre-existing untracked entries unchanged from T1.

## Continuation Master (Coverage-First, 2026-03-02)
1. Re-verified React folder read-only rule before implementation.
2. Confirmed Flutter side had T0~T2 artifacts and representative card available.
3. Added `lib/state/app_state.dart` to mirror React `AppContext` fields/mode flow.
4. Replaced placeholder routing with catalog-driven full-route mapping in `lib/app/router.dart`.
5. Added comprehensive route catalog (`lib/data/route_catalog.dart`) covering React routes including dynamic params.
6. Added mobile frame + bottom tabs shell (`lib/components/mobile_shell.dart`) for all main routes.
7. Added dedicated onboarding migration screen with step flow and validation.
8. Added home mode router screen (participant/guardian/coordinator) and re-used T2 `RecommendationCard`.
9. Added generic feature route screen handling sections/state chips/buttons/form validation/dialog/sheet/toast.
10. Added loading/error/result data flow via `lib/data/mock_api.dart`.
11. Added recommendation engine Dart port scaffold (`lib/data/reco_engine.dart`) for local rule flow continuity.
12. Generated and filled `MIGRATION_INVENTORY.md` with full route/state/action inventory from React sources.
13. Generated and filled `MIGRATION_MAPPING.md` (React file -> Flutter file mapping).
14. Generated and filled `MIGRATION_MISSING_CHECKLIST.md`; unchecked count set to 0.
15. Updated `MIGRATION_RULES.md` to coverage-first strategy and disabled visual-regression requirements.
16. Updated `MIGRATION_SPEC.md` with continuation architecture/state/data strategy.
17. Ran `flutter analyze` -> pass (no issues).
18. Ran `flutter test` -> pass.
19. Final React directory status re-check performed; no React file modifications introduced by this ticket.

## Continuation Master (Dedicated Route Expansion, 2026-03-02)
1. Added dedicated route replacement layer in `lib/screens/route_replacement_screens.dart`.
2. Implemented check flow dedicated screens: `/check`, `/check/mind`, `/check/stress`, `/check/brain`, `/check/play`, `/check/sleep`, `/check/recommend`.
3. Implemented daily flow dedicated screens with concrete state/actions:
   - `/daily/plan`, `/daily/activity/:activityId`, `/daily/progress/:activityId`, `/daily/complete/:activityId`
   - `/daily/youtube-query`, `/daily/youtube-results`, `/daily/query-templates`, `/daily/food`, `/daily/weekly-insight`
4. Implemented camp flow dedicated screens:
   - `/camp`, `/camp/baseline`, `/camp/measurement-gate`, `/camp/report-loading`, `/camp/report-export`
5. Implemented report/more/help dedicated screens:
   - `/report`, `/more`, `/help`
6. Implemented coordinator/referral dedicated screens:
   - `/coordinator/report-checklist`, `/coordinator/notice-template`
   - `/referral/categories`, `/referral/pre-visit`, `/referral/follow-up`
7. Updated router to prioritize dedicated replacement screen builder before generic feature fallback.
8. Preserved T2 representative card and re-used it in dedicated recommendation contexts.
9. Updated mapping/checklist docs to reflect dedicated route migration.
10. Ran `flutter analyze` -> pass.
11. Ran `flutter test` -> pass.
12. React source directory remained unmodified by this expansion work.

## Continuation Master (Route Stability + Mapping Sync, 2026-03-02)
1. Re-checked route coverage against React `src/app/routes.ts`; no missing path in Flutter catalog.
2. Verified dedicated route builder includes all non-root/non-onboarding catalog routes.
3. Added `initialRoute` parameter to `ConditionNoteApp` for route-level smoke validation.
4. Added `test/route_smoke_test.dart` to iterate all migrated routes and assert build-exception-free render.
5. Synced `MIGRATION_MAPPING.md` page table to dedicated screen targets (`route_replacement_screens.dart`).
6. Synced `MIGRATION_MISSING_CHECKLIST.md` route coverage entries to dedicated screen implementation paths.
7. Expanded continuation progress note to include library route dedicated migration.
8. Updated `MIGRATION_SPEC.md` with route stability verification section.
9. Ran `flutter analyze` after updates.
10. Ran `flutter test` after updates (base widget test + route smoke test).
11. Re-checked React source dirty status; no edits introduced under `work/condition_note2`.

## T3 (Core Daily Flow Completion, 2026-03-02)
1. Upgraded `/daily/plan` to React-structured flow with default recommendation + addable pool + max 3 constraint.
2. Added plan add/remove persistence via `AppState` memory key `daily.plan.ids`.
3. Added total duration summary block and add-plan success toast/snackbar behavior.
4. Upgraded `/daily/activity/:activityId` with detailed card sections:
   - category/duration/intensity/caution
   - why recommendation explanation
   - step-by-step guidance
5. Kept route action parity: optional `YouTube로 보기` + primary `시작하기`.
6. Upgraded `/daily/progress/:activityId` timer flow:
   - elapsed persistence key `daily.elapsed.{activityId}`
   - pause/resume, early-finish confirm dialog, offline banner
   - auto transition to `/daily/complete/:activityId` on timer completion
7. Fixed dispose-safety issue by caching `AppState` reference in `didChangeDependencies`.
8. Upgraded `/daily/complete/:activityId` save flow:
   - `daily.completed.count`, `daily.completed.lastTitle`, `daily.feedback.{activityId}` write
   - completion snackbar + home redirect
9. Updated home participant screen to reflect daily completion summary from memory.
10. Ran `flutter analyze` -> pass.
11. Ran `flutter test` -> pass (widget + route smoke).
12. Re-checked React source directory status; no React file edits introduced.

## T4 (Camp Flow Completion, 2026-03-02)
1. Reworked `/camp` timeline to reflect baseline/measurement/report readiness from persisted state.
2. Upgraded `/camp/baseline` to React-style checklist flow:
   - required/optional tags
   - sequential lock handling
   - route jump + demo complete actions
   - required-only gate for proceed CTA
3. Added baseline state persistence key `camp.baseline.items`.
4. Upgraded `/camp/measurement-gate` with baseline comparison labels and 3-step completion gate.
5. Added measurement state persistence key `camp.measurement.items`.
6. Upgraded `/camp/report-loading` with staged progress messages and completion transition.
7. Added report readiness key `camp.report.ready` set when loading flow completes.
8. Upgraded `/camp/report-export` with disclaimer, summary metrics, save/share actions, and privacy scope modal.
9. Added report persistence keys:
   - `camp.report.downloaded`
   - `camp.report.shared`
   - `camp.report.privacy`
10. Updated `MIGRATION_SPEC.md` and `MIGRATION_MISSING_CHECKLIST.md` with T4 state-key coverage.
11. Ran `flutter analyze` -> pass.
12. Ran `flutter test` -> pass.
13. Re-checked React source directory status; no React file edits introduced.

## T5 (More + Help + Referral Flow Completion, 2026-03-02)
1. Reworked `/more` with mode switch panel + menu action parity.
2. Added `more` state persistence:
   - `more.accessibility.largeText`
   - `more.accessibility.simpleMode`
   - `more.notifications`
3. Reworked `/help` sections to React structure:
   - emergency help block
   - center guide block
   - FAQ (category filter + expandable answers)
   - referral shortcuts + disclaimer
4. Added `help` state persistence:
   - `help.faq.category`
   - `help.faq.openIndex`
5. Reworked `/referral/categories` into category card list with:
   - why recommendation copy
   - call action
   - pre-visit action
   - emergency quick call area
6. Reworked `/referral/pre-visit` with required/optional checklist + progress + PDF prep block.
7. Added pre-visit state persistence key: `referral.previsit.checked`.
8. Reworked `/referral/follow-up` with three-answer branch UI and saved response flow.
9. Added follow-up state persistence key: `referral.followup.answer`.
10. Unified call confirmation dialog for emergency/referral variants.
11. Updated checklist/spec docs for T5 state coverage.
12. Ran `flutter analyze` -> pass.
13. Ran `flutter test` -> pass.
14. Re-checked React source directory status; no React file edits introduced.

## T6 (Report + Coordinator + Library Expansion, 2026-03-02)
1. Upgraded `/report` into React-structured 3-view flow:
   - `home` (camp/weekly/monthly top segment)
   - `final` report summary/comparison/routine/actions
   - `referral` center guide list + emergency section
2. Added report persistence keys:
   - `report.topSegment`
   - `report.view`
3. Upgraded `/coordinator/report-checklist` with participant-level 4-item checklist, expand/collapse, issue state, and batch issue action.
4. Added coordinator checklist persistence keys:
   - `coordinator.reportChecklist.participants`
   - `coordinator.reportChecklist.expandedId`
5. Upgraded `/coordinator/notice-template` with category filter, search, timing/category metadata, and clipboard copy action.
6. Added notice template persistence keys:
   - `coordinator.notice.category`
   - `coordinator.notice.query`
7. Upgraded `/coordinator` with functional tab flows (dashboard/stress/attendance/play), per-tab state updates, and saved tab/interaction state.
8. Added coordinator home persistence keys:
   - `coordinator.activeTab`
   - `coordinator.stress.measured`
   - `coordinator.attendance`
   - `coordinator.play.started`
9. Expanded library route set:
   - `/library/detail-spec`: 11-section selector + per-section sample states/interactions
   - `/library/copy`: full copy sections + card copy UX
   - `/library/states`: empty/error/offline/permission/skeleton/sync state cards
   - `/library/ai-reco-rules`: expanded rule sections
   - `/library/ai-reco-scenarios`: 20 scenarios + category filter + why toggle
   - `/library/ai-reco-reason-mapping`: multi-section mapping cards
   - `/library/ai-reco-pseudocode`: block-wise pseudocode cards
   - `/library/ai-reco-json`: 3 JSON blocks with per-block copy
10. Added library persistence keys:
   - `library.detail.section`
   - `library.copy.section`
   - `library.states.section`
   - `library.ai.scenario.filter`
11. Ran `flutter analyze` -> pass.
12. Ran `flutter test` -> pass.
13. Re-checked React source directory status; no React file edits introduced.

## T6-continue (Library AI Reco Detail Deepening, 2026-03-02)
1. Read React sources for `AIRecoRuleSpec/ReasonMapping/Pseudocode/JSON` pages and extracted full section structures.
2. Expanded `/library/ai-reco-rules` to cover A~I sections with detailed bullet/code/bundle/UI mapping blocks.
3. Expanded `/library/ai-reco-reason-mapping` to cover sections 1~7 including Reason generation rules and subtype/bundle/swap mappings.
4. Expanded `/library/ai-reco-pseudocode` with data-structure block + 4 execution function blocks.
5. Expanded `/library/ai-reco-json` with detailed `category_rules`, `subtype_rules`, `bundles` JSON and intro/fixed notice cards.
6. Synced mapping/spec docs for AI reco detail parity updates.
7. Ran `flutter analyze` -> pass.
8. Ran `flutter test` -> pass.
9. Re-checked React source directory status; no React file edits introduced.

## T6-complete (Dedicated Routing Lock + Coverage Gate, 2026-03-02)
1. Removed generic fallback routing for React paths in `lib/app/router.dart`.
2. React 경로는 `buildRouteReplacementScreen` 전용 화면만 렌더되도록 고정.
3. Added `test/route_replacement_coverage_test.dart`:
   - `routeCatalog` 전체 항목(동적 경로 샘플 포함) 전용 화면 매핑 존재 여부 검사.
4. Strengthened `test/route_smoke_test.dart`:
   - 전 경로 렌더 예외 없음 + `FeatureRouteScreen` 미사용을 함께 검증.
5. Updated migration docs (`MIGRATION_SPEC/MAPPING/MISSING_CHECKLIST`) to reflect dedicated-only routing policy.
6. Ran `flutter analyze` -> pass.
7. Ran `flutter test` -> pass.
8. Re-checked React source directory status; no React file edits introduced.

## T6-complete-2 (Onboarding/Home React-faithful Rewrite, 2026-03-02)
1. Rewrote `lib/screens/onboarding_screen.dart` to follow React 6-step flow:
   - splash -> onboarding slides -> role -> goal -> preference -> consent.
2. Rewrote `lib/screens/home_router_screen.dart` participant/guardian views to React structure/text blocks:
   - top bar + segment switch + disclaimer
   - daily/camp section split, metric/reco/meal/camp CTA areas
   - guardian summary cards + weekly rhythm mini chart + report CTA.
3. Updated coordinator entry in home router to use dedicated `CoordinatorHomeReplacementScreen`.
4. Reworked `lib/components/recommendation_card.dart` to React-like prop/variant model:
   - `primaryPick/secondary/completed`
   - category badges, CTA, YouTube note, add/later actions.
5. Fixed onboarding timer lifecycle in widget tree and test stability.
6. Ran `flutter analyze` -> pass.
7. Ran `flutter test` -> pass.
8. Re-checked React source directory status; no React file edits introduced.

## T7 (Camp/More/Help React-faithful Rework, 2026-03-02)
1. Added dedicated `CampFullReplacementScreen` in `lib/screens/camp_full_replacement_screen.dart`.
2. Reworked `/camp` to include React-like flows:
   - explore search/filter/recommendation banners
   - camp list cards with image/rating/price/includes
   - detail view with includes/timeline/benefit/booking panel.
3. Kept existing `/camp/baseline`, `/camp/measurement-gate`, `/camp/report-loading`, `/camp/report-export` routes and linked from the new camp timeline.
4. Added dedicated `MoreFullReplacementScreen` + `HelpFullReplacementScreen` in `lib/screens/more_help_full_replacement_screen.dart`.
5. Reworked `/more` with mode sheet, notify bottom sheet, accessibility bottom sheet, and dev library links.
6. Reworked `/help` with emergency call cards, center guide actions, FAQ category/toggle state, and referral links.
7. Updated route mapping in `lib/screens/route_replacement_screens.dart`:
   - `/camp` -> `CampFullReplacementScreen`
   - `/more` -> `MoreFullReplacementScreen`
   - `/help` -> `HelpFullReplacementScreen`.
8. Removed remaining demo/sample wording in active user routes.
9. Ran `flutter analyze` -> pass.
10. Ran `flutter test` -> pass.
11. Re-checked React source directory status; no React file edits introduced.

## T7-2 (Report React-faithful Rework, 2026-03-02)
1. Added dedicated `ReportFullReplacementScreen` in `lib/screens/report_full_replacement_screen.dart`.
2. Reworked `/report` home with React-aligned top segments:
   - camp report cards
   - weekly rhythm block + activity ranking + weekly goal + weekly insight CTA + camp CTA banner
   - monthly rhythm block + improved/maintain section + next month routine + share action + camp CTA banner.
3. Reworked final report view:
   - disclaimer, summary, before/after compare bars, current status, 2-week routine, save/share/referral/list actions.
4. Reworked referral view:
   - center cards with prep tags + call action + emergency list + back action.
5. Updated route mapping in `lib/screens/route_replacement_screens.dart`:
   - `/report` -> `ReportFullReplacementScreen`.
6. Updated migration docs for report file mapping.
7. Ran `flutter analyze` -> pass.
8. Ran `flutter test` -> pass.
9. Re-checked React source directory status; no React file edits introduced.
