# Migration Missing Checklist

## Route Coverage (React -> Flutter)

- [x] `/onboarding` -> `lib/screens/onboarding_screen.dart` -> submit/consent dialog
- [x] `/` -> `lib/screens/home_router_screen.dart` -> mode switch/quick navigation
- [x] `/camp` -> `lib/screens/camp_full_replacement_screen.dart` -> 탐색/상세/예약 + baseline/gate navigation
- [x] `/check` -> `lib/screens/route_replacement_screens.dart` -> check detail actions
- [x] `/check/mind` -> `lib/screens/route_replacement_screens.dart` -> form validation + dialog
- [x] `/check/stress` -> `lib/screens/route_replacement_screens.dart` -> sheet + daily actions
- [x] `/check/brain` -> `lib/screens/route_replacement_screens.dart` -> dialog + navigation
- [x] `/check/play` -> `lib/screens/route_replacement_screens.dart` -> submit + navigation
- [x] `/check/sleep` -> `lib/screens/route_replacement_screens.dart` -> home navigation
- [x] `/check/recommend` -> `lib/screens/route_replacement_screens.dart` -> youtube navigation
- [x] `/report` -> `lib/screens/report_full_replacement_screen.dart` -> camp/weekly/monthly + final/referral views
- [x] `/more` -> `lib/screens/more_help_full_replacement_screen.dart` -> mode sheet/notify/access/help navigation
- [x] `/daily/plan` -> `lib/screens/route_replacement_screens.dart` -> activity route + sheet
- [x] `/daily/activity/:activityId` -> `lib/screens/route_replacement_screens.dart` -> progress/youtube navigation
- [x] `/daily/progress/:activityId` -> `lib/screens/route_replacement_screens.dart` -> end dialog + complete route
- [x] `/daily/complete/:activityId` -> `lib/screens/route_replacement_screens.dart` -> validation + home navigation
- [x] `/daily/youtube-query` -> `lib/screens/route_replacement_screens.dart` -> results/template/sheet/toast actions
- [x] `/daily/youtube-results` -> `lib/screens/route_replacement_screens.dart` -> loading/error/result states
- [x] `/daily/query-templates` -> `lib/screens/route_replacement_screens.dart` -> search/copy/results actions
- [x] `/daily/food` -> `lib/screens/route_replacement_screens.dart` -> copy + camp actions
- [x] `/daily/weekly-insight` -> `lib/screens/route_replacement_screens.dart` -> goal save/report navigation
- [x] `/camp/baseline` -> `lib/screens/route_replacement_screens.dart` -> checklist submit
- [x] `/camp/measurement-gate` -> `lib/screens/route_replacement_screens.dart` -> loading route action
- [x] `/camp/report-loading` -> `lib/screens/route_replacement_screens.dart` -> export route action
- [x] `/camp/report-export` -> `lib/screens/route_replacement_screens.dart` -> share dialog/report/home actions
- [x] `/coordinator` -> `lib/screens/route_replacement_screens.dart` (plus home mode) -> coordinator tool routes
- [x] `/coordinator/report-checklist` -> `lib/screens/route_replacement_screens.dart` -> submit/back actions
- [x] `/coordinator/notice-template` -> `lib/screens/route_replacement_screens.dart` -> search/copy actions
- [x] `/referral/categories` -> `lib/screens/route_replacement_screens.dart` -> pre-visit + dialog actions
- [x] `/referral/pre-visit` -> `lib/screens/route_replacement_screens.dart` -> checklist submit route
- [x] `/referral/follow-up` -> `lib/screens/route_replacement_screens.dart` -> answer submit + dialog
- [x] `/help` -> `lib/screens/more_help_full_replacement_screen.dart` -> faq/referral/dialog actions
- [x] `/library/detail-spec` -> `lib/screens/route_replacement_screens.dart` -> sheet/dialog/actions
- [x] `/library/copy` -> `lib/screens/route_replacement_screens.dart` -> copy toast/action
- [x] `/library/states` -> `lib/screens/route_replacement_screens.dart` -> state toggle/toast
- [x] `/library/ai-reco-rules` -> `lib/screens/route_replacement_screens.dart` -> scenarios/json/sheet actions
- [x] `/library/ai-reco-scenarios` -> `lib/screens/route_replacement_screens.dart` -> filter/run/dialog actions
- [x] `/library/ai-reco-reason-mapping` -> `lib/screens/route_replacement_screens.dart` -> doc link actions
- [x] `/library/ai-reco-pseudocode` -> `lib/screens/route_replacement_screens.dart` -> doc link actions
- [x] `/library/ai-reco-json` -> `lib/screens/route_replacement_screens.dart` -> copy/rules actions

## Shared Components / State / Data

- [x] App shell + bottom tabs -> `lib/components/mobile_shell.dart`
- [x] App context state (`mode/currentDay/totalDays/userName`) -> `lib/state/app_state.dart`
- [x] Representative card(T2) 재사용 -> `lib/components/recommendation_card.dart`
- [x] Daily plan flow state keys (`daily.plan.ids`, `daily.elapsed.*`, `daily.completed.*`, `daily.feedback.*`) -> `lib/screens/route_replacement_screens.dart` + `lib/screens/home_router_screen.dart`
- [x] Camp flow state keys (`camp.baseline.*`, `camp.measurement.*`, `camp.report.*`) -> `lib/screens/camp_full_replacement_screen.dart` + `lib/screens/route_replacement_screens.dart`
- [x] More/Help/Referral state keys (`more.*`, `help.faq.*`, `referral.previsit.*`, `referral.followup.*`) -> `lib/screens/more_help_full_replacement_screen.dart` + `lib/screens/route_replacement_screens.dart`
- [x] Report/Coordinator/Library state keys (`report.*`, `coordinator.*`, `library.*`) -> `lib/screens/route_replacement_screens.dart`
- [x] Route별 action handlers(dialog/sheet/toast/submit) -> `lib/screens/route_replacement_screens.dart` + `lib/screens/camp_full_replacement_screen.dart` + `lib/screens/more_help_full_replacement_screen.dart` (+ `onboarding/home` 개별 화면)
- [x] Route matching(dynamic params 포함) -> `lib/data/route_catalog.dart` + `lib/app/router.dart`
- [x] Recommendation data flow 대응 -> `lib/data/reco_engine.dart`
- [x] Loading/error mock API 대응 -> `lib/data/mock_api.dart`

## Assets

- [x] Pretendard fonts (400/500/600/700) -> `assets/fonts`
- [x] Lucide SVG vendor set -> `assets/icons/lucide`
- [x] Remote/fallback images -> `assets/images/remote`, `assets/images/fallback`

## Checklist Result

- [x] unchecked 항목 0

## Continuation Progress (Dedicated Screens)

- [x] 주요 업무 라우트 전용 화면 구현 완료 (check/daily/camp/report/more/help/coordinator/referral/library)
- [x] 전용 라우트는 `lib/screens/route_replacement_screens.dart` + `lib/screens/camp_full_replacement_screen.dart` + `lib/screens/more_help_full_replacement_screen.dart`에서 개별 상태/액션 보유
- [x] `lib/app/router.dart`에서 React 라우트는 전용 화면만 매칭 (generic fallback 미사용)
- [x] 라우트 스모크 테스트: `test/route_smoke_test.dart` (전 경로 빌드 예외 + generic fallback 미사용)
- [x] 전용 매핑 커버리지 테스트: `test/route_replacement_coverage_test.dart` (routeCatalog 전 항목 검사)
