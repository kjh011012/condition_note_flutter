# Migration Inventory (Coverage-First)

## Scan Scope
- React read-only root: `/Users/jeonghunkim/work/condition_note2`
- Target scanned files:
  - `src/app/routes.ts`
  - `src/app/pages/**/*.tsx`
  - `src/app/components/ui/**/*.tsx`
  - `src/app/context/AppContext.tsx`
  - `src/app/utils/recoEngine.ts`

## Runtime / Data Flow Inventory
- Router: `react-router createBrowserRouter` (`src/app/routes.ts`)
- Global context: `AppContext` (`mode`, `currentDay`, `totalDays`, `userName`)
- Toast: `AppToast` context provider
- State pattern: per-page `useState` and route params/search params
- LocalStorage/sessionStorage/indexedDB:
  - direct usage not found in `src/app/**`
- API/fetch/axios:
  - direct network API call not found in route pages/components
  - recommendation logic is local rule engine (`recoEngine.ts`)

## Route Inventory (React Source Grounded)

| Route | React Component | Source File | Core Sections/Elements | Core Actions | Input/Form | Modal/Dialog/Sheet | State Keys |
|---|---|---|---|---|---|---|---|
| `/onboarding` | `OnboardingPage` | `src/app/pages/onboarding/OnboardingPage.tsx` | splash/slide/role/goal/topic/consent | next/start | yes | dialog-like consent detail | `step`, `slideIndex`, `selectedRole`, `selectedGoal`, `selectedTopics`, `intensity`, `notifications`, `consents` |
| `/` | `HomeRouter` -> mode pages | `src/app/pages/home/HomeRouter.tsx` | participant/guardian/coordinator mode switch | plan/check/report/more | partial | sync/status sheets via child components | mode from AppContext |
| `/camp` | `CampPage` | `src/app/pages/camp/CampPage.tsx` | camp cards, filters, segments | baseline/gate navigate | yes | booking/detail panels | `topSegment`, `activeSegment`, `activeFilter`, `showDetail`, `showBooking` |
| `/check` | `CheckHub` | `src/app/pages/check/CheckHub.tsx` | check hub cards | check detail routes | no | no | `completed` |
| `/check/mind` | `MindCheck` | `src/app/pages/check/MindCheck.tsx` | mood/anxiety/motivation sliders | save/back | yes | safety dialog | `step`, `mood`, `anxiety`, `motivation`, `safetyDialog` |
| `/check/stress` | `StressResult` | `src/app/pages/check/StressResult.tsx` | stress result cards | plan/youtube/back | no | explain/quality sheets | `showExplain`, `showQuality`, `coldHands`, `moved`, `qualitySubmitted` |
| `/check/brain` | `BrainCheck` | `src/app/pages/check/BrainCheck.tsx` | game intro/session | plan/youtube/back | partial | referral dialog | `step`, `showReferralDialog` |
| `/check/play` | `PlayCheck` | `src/app/pages/check/PlayCheck.tsx` | score cards/steps | save/youtube/plan | yes | no | `step`, `memoryScore`, `attentionScore`, `flexScore`, `consistScore`, `moodScore`, `energyScore` |
| `/check/sleep` | `SleepDetail` | `src/app/pages/check/SleepDetail.tsx` | sleep detail metrics | home | no | no | none |
| `/check/recommend` | `TodayRecommend` | `src/app/pages/check/TodayRecommend.tsx` | body/mind/food segment | youtube/back | no | no | `activeSection` |
| `/report` | `ReportPage` | `src/app/pages/report/ReportPage.tsx` | report segments/views | weekly insight | no | no | `topSegment`, `view` |
| `/more` | `MorePage` | `src/app/pages/more/MorePage.tsx` | mode/accessibility/notify/help | help route | toggles | multiple sheets | `showModeSheet`, `showAccessibility`, `showNotify`, `largeText`, `simpleMode`, `notifications` |
| `/daily/plan` | `TodayPlanPage` | `src/app/pages/daily/TodayPlanPage.tsx` | plan checklist/add flow | activity detail navigate | partial | add sheet | `plans`, `showAddSheet` |
| `/daily/activity/:activityId` | `ActivityDetailPage` | `src/app/pages/daily/ActivityDetailPage.tsx` | activity detail | progress/youtube | no | no | route param `activityId` |
| `/daily/progress/:activityId` | `ActivityProgressPage` | `src/app/pages/daily/ActivityProgressPage.tsx` | timer/pause/offline/end | complete route | no | end confirm dialog | `elapsed`, `isPaused`, `isOffline`, `showEndConfirm` |
| `/daily/complete/:activityId` | `ActivityCompletePage` | `src/app/pages/daily/ActivityCompletePage.tsx` | completion feedback | save/home | yes | no | `moodRating`, `bodyFeeling`, `saved` |
| `/daily/youtube-query` | `YouTubeQueryPage` | `src/app/pages/daily/YouTubeQueryPage.tsx` | category/query/settings/why | results/template | partial | why/settings sheets | `activeCategory`, `selectedChip`, `copiedQuery`, `showWhySheet`, `showSettingsSheet`, `settings` |
| `/daily/youtube-results` | `YouTubeResultsPage` | `src/app/pages/daily/YouTubeResultsPage.tsx` | loading/result/empty/error | back/retry | no | no | `activeFilter`, `viewState` |
| `/daily/query-templates` | `QueryTemplateLibrary` | `src/app/pages/daily/QueryTemplateLibrary.tsx` | category/search/template list | results/back/copy | yes | no | `activeCategory`, `searchText`, `copiedIdx` |
| `/daily/food` | `FoodIdeasPage` | `src/app/pages/daily/FoodIdeasPage.tsx` | meal cards/copy/camp interest | camp route | partial | no | `copiedIdx`, `campInterest` |
| `/daily/weekly-insight` | `WeeklyInsightPage` | `src/app/pages/daily/WeeklyInsightPage.tsx` | weekly rhythm/goal | save/report | yes | no | `selectedGoal`, `goalSaved` |
| `/camp/baseline` | `BaselineChecklistPage` | `src/app/pages/camp/BaselineChecklistPage.tsx` | baseline checklist | save/back | yes | no | `items` |
| `/camp/measurement-gate` | `MeasurementGatePage` | `src/app/pages/camp/MeasurementGatePage.tsx` | final day checks | loading route | partial | no | `items` |
| `/camp/report-loading` | `ReportLoadingPage` | `src/app/pages/camp/ReportLoadingPage.tsx` | progress steps | export route | no | no | `currentStep`, `isDone` |
| `/camp/report-export` | `ReportExportPage` | `src/app/pages/camp/ReportExportPage.tsx` | download/share/privacy | report/home | toggles | share modal | `showShareModal`, `downloaded`, `shared`, `privacySettings` |
| `/coordinator` | `CoordinatorHome` | `src/app/pages/coordinator/CoordinatorHome.tsx` | dashboard/stress/attendance/play tabs | checklist/template routes | yes | no | `activeTab` |
| `/coordinator/report-checklist` | `ReportChecklist` | `src/app/pages/coordinator/ReportChecklist.tsx` | participant checklist | update status | partial | no | `participants`, `expandedId` |
| `/coordinator/notice-template` | `NoticeTemplate` | `src/app/pages/coordinator/NoticeTemplate.tsx` | category/search/template cards | copy/back | yes | no | `activeCategory`, `copiedId`, `searchQuery` |
| `/referral/categories` | `ReferralCategoryList` | `src/app/pages/referral/ReferralCategoryList.tsx` | category list | pre-visit | no | safety dialog | `safetyDialog` |
| `/referral/pre-visit` | `PreVisitChecklist` | `src/app/pages/referral/PreVisitChecklist.tsx` | pre-visit checklist | report-export route | yes | no | `checked` |
| `/referral/follow-up` | `FollowUpCheck` | `src/app/pages/referral/FollowUpCheck.tsx` | yes/no followup | report/home/category/pre-visit | partial | safety dialog | `answer`, `safetyDialog` |
| `/help` | `HelpPage` | `src/app/pages/more/HelpPage.tsx` | faq/help/referral links | referral routes | no | safety dialog | `openFaq`, `safetyDialog` |
| `/library/detail-spec` | `DetailSpecPage` | `src/app/pages/library/DetailSpecPage.tsx` | detail spec demos | more route | yes | explain/safety overlays | `activeSection`, `modeKey`, `showExplain`, `showSafety`, `stepperVal`, `planItems`, `consentA`, `consentB` |
| `/library/copy` | `CopyLibraryPage` | `src/app/pages/library/CopyLibraryPage.tsx` | copy sections/cards | copy/back | partial | safety confirm | `active`, `copiedId` |
| `/library/states` | `StateLibraryPage` | `src/app/pages/library/StateLibraryPage.tsx` | state samples | switch section/back | no | no | `active` |
| `/library/ai-reco-rules` | `AIRecoRuleSpecPage` | `src/app/pages/library/AIRecoRuleSpecPage.tsx` | rule accordion | scenarios/json links | no | sheet | `open` |
| `/library/ai-reco-scenarios` | `AIRecoScenariosPage` | `src/app/pages/library/AIRecoScenariosPage.tsx` | scenario cards/filter | youtube-results | partial | why overlay | `showWhy`, `filterCat` |
| `/library/ai-reco-reason-mapping` | `AIRecoReasonMappingPage` | `src/app/pages/library/AIRecoReasonMappingPage.tsx` | reason-subtype mapping | pseudocode/scenario links | no | no | `open` |
| `/library/ai-reco-pseudocode` | `AIRecoPseudocodePage` | `src/app/pages/library/AIRecoPseudocodePage.tsx` | pseudocode docs | scenario/reason links | no | no | none |
| `/library/ai-reco-json` | `AIRecoJSONPage` | `src/app/pages/library/AIRecoJSONPage.tsx` | json rule set | copy/rules/scenario links | no | no | `copied` |

## Assets Inventory (React -> Flutter)
- Fonts:
  - Pretendard 400/500/600/700 OTF 확보 (`assets/fonts/*.otf`)
- Icons:
  - `lucide-react` 사용 아이콘 SVG 벤더링 (`assets/icons/lucide/*.svg`)
- Images:
  - React 하드코딩 remote 이미지 다운로드본 + fallback SVG 포함 (`assets/images/remote`, `assets/images/fallback`)

## Storage / API Inventory Conclusion
- React 기준 local storage key: 없음(직접 호출 코드 부재)
- React 기준 API endpoint: 없음(fetch/axios 호출 부재)
- Flutter 대응 원칙:
  - 저장소는 메모리 상태(`AppState`) 유지
  - 네트워크는 mock API 계층으로 로딩/에러 상태만 동일 흐름 보장
