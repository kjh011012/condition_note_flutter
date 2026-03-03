# Migration Mapping (React -> Flutter)

## Router / App Shell

| React Source | Flutter Target |
|---|---|
| `src/main.tsx` | `lib/main.dart` |
| `src/app/App.tsx` | `lib/app/app.dart` |
| `src/app/routes.ts` | `lib/app/router.dart` + `lib/data/route_catalog.dart` |
| `src/app/components/layout/MobileLayout.tsx` | `lib/components/mobile_shell.dart` |
| `src/app/components/layout/BottomTabs.tsx` | `lib/components/mobile_shell.dart` |
| `src/app/context/AppContext.tsx` | `lib/state/app_state.dart` |
| `src/app/components/ui/AppToast.tsx` | `ScaffoldMessenger` usage in `lib/screens/feature_route_screen.dart` |

## Page Mapping

| React Page | Flutter Screen |
|---|---|
| `src/app/pages/onboarding/OnboardingPage.tsx` | `lib/screens/onboarding_screen.dart` |
| `src/app/pages/home/HomeRouter.tsx` | `lib/screens/home_router_screen.dart` |
| `src/app/pages/home/HomePage.tsx` | `lib/screens/home_router_screen.dart` |
| `src/app/pages/guardian/GuardianHome.tsx` | `lib/screens/home_router_screen.dart` |
| `src/app/pages/coordinator/CoordinatorHome.tsx` | `lib/screens/route_replacement_screens.dart` (`CoordinatorHomeReplacementScreen`) + `lib/screens/home_router_screen.dart` (mode 홈 카드) |
| `src/app/pages/camp/CampPage.tsx` | `lib/screens/camp_full_replacement_screen.dart` (`CampFullReplacementScreen`) |
| `src/app/pages/check/CheckHub.tsx` | `lib/screens/route_replacement_screens.dart` (`CheckHubReplacementScreen`) |
| `src/app/pages/check/MindCheck.tsx` | `lib/screens/route_replacement_screens.dart` (`MindCheckReplacementScreen`) |
| `src/app/pages/check/StressResult.tsx` | `lib/screens/route_replacement_screens.dart` (`StressResultReplacementScreen`) |
| `src/app/pages/check/BrainCheck.tsx` | `lib/screens/route_replacement_screens.dart` (`BrainCheckReplacementScreen`) |
| `src/app/pages/check/PlayCheck.tsx` | `lib/screens/route_replacement_screens.dart` (`PlayCheckReplacementScreen`) |
| `src/app/pages/check/SleepDetail.tsx` | `lib/screens/route_replacement_screens.dart` (`SleepDetailReplacementScreen`) |
| `src/app/pages/check/TodayRecommend.tsx` | `lib/screens/route_replacement_screens.dart` (`TodayRecommendReplacementScreen`) |
| `src/app/pages/report/ReportPage.tsx` | `lib/screens/report_full_replacement_screen.dart` (`ReportFullReplacementScreen`) |
| `src/app/pages/more/MorePage.tsx` | `lib/screens/more_help_full_replacement_screen.dart` (`MoreFullReplacementScreen`) |
| `src/app/pages/more/HelpPage.tsx` | `lib/screens/more_help_full_replacement_screen.dart` (`HelpFullReplacementScreen`) |
| `src/app/pages/daily/TodayPlanPage.tsx` | `lib/screens/route_replacement_screens.dart` (`TodayPlanReplacementScreen`) |
| `src/app/pages/daily/ActivityDetailPage.tsx` | `lib/screens/route_replacement_screens.dart` (`ActivityDetailReplacementScreen`) |
| `src/app/pages/daily/ActivityProgressPage.tsx` | `lib/screens/route_replacement_screens.dart` (`ActivityProgressReplacementScreen`) |
| `src/app/pages/daily/ActivityCompletePage.tsx` | `lib/screens/route_replacement_screens.dart` (`ActivityCompleteReplacementScreen`) |
| `src/app/pages/daily/YouTubeQueryPage.tsx` | `lib/screens/route_replacement_screens.dart` (`YouTubeQueryReplacementScreen`) |
| `src/app/pages/daily/YouTubeResultsPage.tsx` | `lib/screens/route_replacement_screens.dart` (`YouTubeResultsReplacementScreen`) |
| `src/app/pages/daily/QueryTemplateLibrary.tsx` | `lib/screens/route_replacement_screens.dart` (`QueryTemplateLibraryReplacementScreen`) |
| `src/app/pages/daily/FoodIdeasPage.tsx` | `lib/screens/route_replacement_screens.dart` (`FoodIdeasReplacementScreen`) |
| `src/app/pages/daily/WeeklyInsightPage.tsx` | `lib/screens/route_replacement_screens.dart` (`WeeklyInsightReplacementScreen`) |
| `src/app/pages/camp/BaselineChecklistPage.tsx` | `lib/screens/route_replacement_screens.dart` (`BaselineChecklistReplacementScreen`) |
| `src/app/pages/camp/MeasurementGatePage.tsx` | `lib/screens/route_replacement_screens.dart` (`MeasurementGateReplacementScreen`) |
| `src/app/pages/camp/ReportLoadingPage.tsx` | `lib/screens/route_replacement_screens.dart` (`ReportLoadingReplacementScreen`) |
| `src/app/pages/camp/ReportExportPage.tsx` | `lib/screens/route_replacement_screens.dart` (`ReportExportReplacementScreen`) |
| `src/app/pages/coordinator/ReportChecklist.tsx` | `lib/screens/route_replacement_screens.dart` (`CoordinatorReportChecklistReplacementScreen`) |
| `src/app/pages/coordinator/NoticeTemplate.tsx` | `lib/screens/route_replacement_screens.dart` (`CoordinatorNoticeTemplateReplacementScreen`) |
| `src/app/pages/referral/ReferralCategoryList.tsx` | `lib/screens/route_replacement_screens.dart` (`ReferralCategoryListReplacementScreen`) |
| `src/app/pages/referral/PreVisitChecklist.tsx` | `lib/screens/route_replacement_screens.dart` (`PreVisitChecklistReplacementScreen`) |
| `src/app/pages/referral/FollowUpCheck.tsx` | `lib/screens/route_replacement_screens.dart` (`FollowUpCheckReplacementScreen`) |
| `src/app/pages/library/DetailSpecPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryDetailSpecReplacementScreen`) |
| `src/app/pages/library/CopyLibraryPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryCopyReplacementScreen`) |
| `src/app/pages/library/StateLibraryPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryStatesReplacementScreen`) |
| `src/app/pages/library/AIRecoRuleSpecPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryAiRecoRulesReplacementScreen`) |
| `src/app/pages/library/AIRecoScenariosPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryAiRecoScenariosReplacementScreen`) |
| `src/app/pages/library/AIRecoReasonMappingPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryAiRecoReasonMappingReplacementScreen`) |
| `src/app/pages/library/AIRecoPseudocodePage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryAiRecoPseudocodeReplacementScreen`) |
| `src/app/pages/library/AIRecoJSONPage.tsx` | `lib/screens/route_replacement_screens.dart` (`LibraryAiRecoJsonReplacementScreen`) |

## Shared UI / Data Mapping

| React Source | Flutter Target |
|---|---|
| `src/app/components/ui/RecommendationCard.tsx` | `lib/components/recommendation_card.dart` |
| `src/app/components/figma/ImageWithFallback.tsx` | `assets/images/fallback/image-error.svg` + Flutter image fallback handling |
| `src/app/utils/recoEngine.ts` | `lib/data/reco_engine.dart` |
| `lucide-react` imports | `assets/icons/lucide/*.svg` + `lib/components/lucide_icon.dart` + `lib/design_system/icons.dart` |

## Dedicated Route Replacement Update

| Flutter Route Strategy | File |
|---|---|
| Check flow dedicated screens | `lib/screens/route_replacement_screens.dart` (`/check`, `/check/mind`, `/check/stress`, `/check/brain`, `/check/play`, `/check/sleep`, `/check/recommend`) |
| Daily flow dedicated screens | `lib/screens/route_replacement_screens.dart` (`/daily/plan`, `/daily/activity/:activityId`, `/daily/progress/:activityId`, `/daily/complete/:activityId`, `/daily/youtube-query`, `/daily/youtube-results`, `/daily/query-templates`, `/daily/food`, `/daily/weekly-insight`) |
| Camp flow dedicated screens | `/camp` -> `lib/screens/camp_full_replacement_screen.dart`, 나머지 camp 상세 라우트(`/camp/baseline`,`/camp/measurement-gate`,`/camp/report-loading`,`/camp/report-export`) -> `lib/screens/route_replacement_screens.dart` |
| Report/More/Help dedicated screens | `/report` -> `lib/screens/report_full_replacement_screen.dart`, `/more`/`/help` -> `lib/screens/more_help_full_replacement_screen.dart` |
| Coordinator/Referral dedicated screens | `lib/screens/route_replacement_screens.dart` (`/coordinator`, `/coordinator/report-checklist`, `/coordinator/notice-template`, `/referral/categories`, `/referral/pre-visit`, `/referral/follow-up`) |
| Library dedicated screens | `lib/screens/route_replacement_screens.dart` (`/library/detail-spec`, `/library/copy`, `/library/states`, `/library/ai-reco-rules`, `/library/ai-reco-scenarios`, `/library/ai-reco-reason-mapping`, `/library/ai-reco-pseudocode`, `/library/ai-reco-json`) |
| Router wiring policy | `lib/app/router.dart` (`buildRouteReplacementScreen` only for React routes, generic fallback 미사용) |

## AI Reco Doc Detail Mapping (T6-continue)

| React Library Doc | Flutter Detail |
|---|---|
| `src/app/pages/library/AIRecoRuleSpecPage.tsx` | `LibraryAiRecoRulesReplacementScreen` (`A~I` sections + scenario/json/sheet links) |
| `src/app/pages/library/AIRecoReasonMappingPage.tsx` | `LibraryAiRecoReasonMappingReplacementScreen` (`1~7` sections + pseudocode/scenario links) |
| `src/app/pages/library/AIRecoPseudocodePage.tsx` | `LibraryAiRecoPseudocodeReplacementScreen` (data structures + 4 function code blocks) |
| `src/app/pages/library/AIRecoJSONPage.tsx` | `LibraryAiRecoJsonReplacementScreen` (detailed `category/subtype/bundles` JSON + per-block copy) |

## Home / Onboarding Rewrite Update

| React Source | Flutter Target |
|---|---|
| `src/app/pages/onboarding/OnboardingPage.tsx` | `lib/screens/onboarding_screen.dart` (6-step flow) |
| `src/app/pages/home/HomePage.tsx` | `lib/screens/home_router_screen.dart` (`_ParticipantHomeScreen`) |
| `src/app/pages/guardian/GuardianHome.tsx` | `lib/screens/home_router_screen.dart` (`_GuardianHomeScreen`) |
| `src/app/components/ui/RecommendationCard.tsx` | `lib/components/recommendation_card.dart` (`variant/props` parity extension) |
