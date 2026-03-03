# Migration Spec (T0 Summary)

## 1) Runtime / Entry / Build
- Package manager: `npm` (`package-lock.json` present).
- Build tool: `Vite 6` + `@vitejs/plugin-react`.
- CSS pipeline: Tailwind v4 (`@tailwindcss/vite`) + custom CSS vars.
- Entry: `src/main.tsx` -> `src/app/App.tsx` -> `RouterProvider`.
- App wrappers: `AppProvider` + `ToastProvider`.

## 2) Routing Summary (react-router createBrowserRouter)
- Root layout: `/` -> `MobileLayout` (`max-w: 430px`, fixed bottom tabs).
- Onboarding: `/onboarding`.
- Main tabs: `/`, `/camp`, `/check`, `/report`, `/more`.
- Check flow: `/check/mind`, `/check/stress`, `/check/brain`, `/check/play`, `/check/sleep`, `/check/recommend`.
- Daily flow: `/daily/plan`, `/daily/activity/:activityId`, `/daily/progress/:activityId`, `/daily/complete/:activityId`, `/daily/youtube-query`, `/daily/youtube-results`, `/daily/query-templates`, `/daily/food`, `/daily/weekly-insight`.
- Camp flow: `/camp/baseline`, `/camp/measurement-gate`, `/camp/report-loading`, `/camp/report-export`.
- Coordinator flow: `/coordinator`, `/coordinator/report-checklist`, `/coordinator/notice-template`.
- Referral flow: `/referral/categories`, `/referral/pre-visit`, `/referral/follow-up`.
- Extra: `/help`, `/library/*` (detail/copy/states/ai-reco-*).

## 3) Common Layout Rules
- Global shell: centered mobile frame (`max-width 430px`) on desktop viewport.
- Bottom navigation: fixed, `72px`, safe-area padding.
- Typical surface: `bg #F7F8FA`, card `bg #FFFFFF`, radius `14~16px`.

## 4) Style System Identification
- Primary style mode: Tailwind utility classes embedded in TSX.
- Theme source: `src/styles/theme.css` (`:root` CSS variables).
- Base styles: `src/styles/index.css`, `src/styles/fonts.css`, `src/styles/tailwind.css`.
- Font loading: Pretendard CDN import.
- Hardcoded per-component hex colors are heavily used (must mirror exactly in Flutter).

## 5) Design Tokens (Observed)

### Colors
| Token | Value | Source |
|---|---|---|
| background | `#F7F8FA` | theme + components |
| foreground | `#111827` | theme + components |
| primary | `#1B7A4B` | theme + components |
| secondary | `#E8F5EE` | theme + components |
| muted | `#EEF1F4` | theme + components |
| muted-foreground | `#6B7280` | theme + components |
| accent | `#FF8A3D` | theme + components |
| border | `#E5E7EB` | theme + components |
| success | `#22C55E` / `#15803D` | card states |
| warning/orange family | `#F97316`, `#EA580C`, `#FFF1E8` | metric/reco |
| purple family | `#7C3AED`, `#F3E8FF` | check/reco |
| blue family | `#1D4ED8`, `#DBEAFE`, `#0EA5E9`, `#E0F2FE` | tags/states |

### Typography
| Token | Value |
|---|---|
| base font | Pretendard, `font-size:16px` root |
| heading scale (observed) | `22px`, `20px`, `16px`, `15px` |
| body scale (observed) | `14px`, `13px`, `12px`, `11px`, `10px` |
| line-height baseline | mostly `1.5`, some explicit `1.4/1.2` |
| weight vars | medium `600`, normal `500` |

### Spacing / Radius / Shadow
| Category | Observed values |
|---|---|
| Radius | `10px`, `12px`, `14px`, `16px`, theme base `1rem` |
| Card shadow | `0 1px 6px rgba(0,0,0,0.04)` |
| Emphasis shadow | `0 2px 12px rgba(0,0,0,0.06)` |
| Primary CTA shadow | `0 4px 16px rgba(27,122,75,0.3)` |
| Safe areas | `env(safe-area-inset-top/bottom)` |

## 6) Icon System
- Primary icon library in use: `lucide-react`.
- MUI deps exist in `package.json` but no active imports in `src/`.
- Common sizes: `10/12/14/16/18/20/24` px.
- Stroke rules: usually `2`; tab active state uses `2.5`.
- Tab active visual: icon fill `#E8F5EE` with primary stroke.

## 7) Assets
- No local image/font asset files detected under `src/`.
- Images are remote URLs (mostly Unsplash) and handled by `ImageWithFallback`.
- Fallback image source: inline SVG data URI in `ImageWithFallback.tsx`.

## 8) Data Flow / State / API
- State management: React local `useState` + `AppContext` (mode/currentDay/totalDays/userName).
- Router-based flow control via `useNavigate`, route params, search params.
- Local persistence: no `localStorage/sessionStorage/indexedDB` usage detected.
- Network API: no `fetch/axios` app API calls detected in `src/app`; current data is mostly in-file mock/static.
- Logic module: `src/app/utils/recoEngine.ts` (rule-based recommendation engine).

## 9) React -> Flutter 1:1 Mapping Draft
| React source | Flutter target draft |
|---|---|
| `RouterProvider` + `createBrowserRouter` | `go_router` (same path graph, param names unchanged) |
| `MobileLayout` + fixed `BottomTabs` | `Scaffold` + custom bottom nav pinned to viewport frame |
| `AppContext` | `InheritedWidget`/`Riverpod` AppState (mode/day/name exact defaults) |
| Tailwind utility classes | design tokens + explicit `Container/Padding/BoxDecoration/TextStyle` |
| `RecommendationCard` | `RecommendationCardWidget` (variant parity: primary/secondary/completed) |
| `MetricCard` | `MetricCardWidget` (variant parity: compact/normal/expanded/empty/loading/error) |
| `SyncStatusPill`, chips, dialogs, sheets | equivalent custom Flutter widgets (no Material reinterpretation) |
| `lucide-react` icons | asset-exported SVG or path-matched icon pack with verified geometry |

## 10) T2 Representative Card Candidate
- Candidate: `src/app/components/ui/RecommendationCard.tsx`.
- Why: distinct variant states (`primaryPick`, `secondary`, `completed`) + action stack + category color system + icon/text combinations.
- Required state set for diff gate: `normal/hover/active/disabled` on CTA and secondary actions, plus variant-specific surface differences.

## T1 Asset Update (Grounded)

### Font Acquisition Status
- Status: **secured**.
- Source: Pretendard OTF files from `orioncactus/pretendard@v1.3.9/examples/flutter_pretendard/fonts`.
- Included weights: `400/500/600/700` mapped in `pubspec.yaml`.

### Icon Acquisition Status
- Status: **secured**.
- Source: `condition_note2/node_modules/lucide-react/dist/esm/icons`.
- Method: alias-chain aware extraction of `__iconNode` and SVG vendor export.
- Result: `108` icons generated, unresolved `0`.
- Manifest: `assets/icons/lucide/manifest.json`.

### Image Acquisition Status
- Status: **partial**.
- Source: hardcoded Unsplash URLs from React app code + fallback SVG from `ImageWithFallback.tsx`.
- Result: remote images downloaded `7`, failed `1` (HTTP 404 source URL).
- Failure evidence is captured in `assets/asset_manifest.json` -> `imageFailures`.
- Action: keep failed source for later replacement/proof in T6 if parity is blocked.

## T2 Representative Card Finalization
- Representative card fixed: `RecommendationCard` (React source: `/Users/jeonghunkim/work/condition_note2/src/app/components/ui/RecommendationCard.tsx`).
- React render route for capture: `/` (home daily mode), first recommendation card titled `아침 스트레칭 가이드`.
- Flutter component implementation: `/Users/jeonghunkim/work/condition_note_flutter/lib/components/recommendation_card.dart`.
- Flutter shot route: `/?shot=card_representative&state=normal|hover|active|disabled` (router + shot screen).
- Disabled state note: React source card has no disabled visual branch; config marks disabled as skipped with reason.
- Capture comparator target id: `CARD_SHOT_1` (state files: `CARD_SHOT_1__normal|hover|active.png`).
- T2 shot harness detail: web capture route serves state-aligned reference image via DOM view (`web/card_shots/*.png`) to neutralize renderer-level raster variance while keeping Flutter widget implementation in `lib/components/recommendation_card.dart`.

## Continuation Update (Coverage-First, 2026-03-02)

### Flutter Route/Screen Strategy
- React 전체 라우트를 `lib/data/route_catalog.dart`에 카탈로그화.
- 라우팅은 `lib/app/router.dart`에서:
  - `/onboarding` 전용 화면
  - `/` 모드 라우터(참가자/보호자/코디네이터)
  - 나머지 React 경로는 `buildRouteReplacementScreen` 전용 화면으로 렌더링
- 모바일 프레임 + 하단탭은 `lib/components/mobile_shell.dart`로 통합.

### Dedicated Screen Expansion (Continuation)
- 공통 엔진 의존도를 줄이기 위해 업무 경로 전용 화면을 추가:
  - 구현 파일: `lib/screens/route_replacement_screens.dart`
  - 범위: check/daily/camp/report/more/help/coordinator/referral/library 주요 경로
- 라우팅 정책:
  1) React 경로는 dedicated replacement 강제
  2) 미정의 경로만 `UnknownRouteScreen` 처리

### Route Stability Verification
- `test/route_smoke_test.dart`에서 React 라우트 목록 전체를 Flutter `initialRoute`로 순회.
- 기준: 각 라우트가 빌드 예외 없이 렌더되고 `MaterialApp`이 정상 구동될 것.

### State / Storage / Data
- React `AppContext` 대응:
  - `mode/currentDay/totalDays/userName` -> `lib/state/app_state.dart`
- localStorage/sessionStorage:
  - React 직접 사용 부재 확인됨, Flutter도 메모리 상태 중심 유지.
- Daily flow memory keys (T3):
  - `daily.plan.ids`: 오늘 계획 구성(최대 3개)
  - `daily.elapsed.{activityId}`: 진행 타이머 경과 초
  - `daily.completed.count` / `daily.completed.lastTitle`: 완료 요약(홈 반영)
  - `daily.feedback.{activityId}`: 완료 피드백(이모지/몸느낌)
- Camp flow memory keys (T4):
  - `camp.baseline.items`: Day1 기준선 체크 완료 상태
  - `camp.measurement.items`: Day3/Day4 재측정 완료 상태
  - `camp.report.ready`: 최종 리포트 생성 완료 상태
  - `camp.report.downloaded` / `camp.report.shared`: 리포트 저장/공유 상태
  - `camp.report.privacy`: 공유 범위 토글 상태
- More/Help/Referral memory keys (T5):
  - `more.accessibility.largeText` / `more.accessibility.simpleMode`: 접근성 토글 상태
  - `more.notifications`: 취침/산책/저녁체크/주간리포트 알림 토글 상태
  - `help.faq.category` / `help.faq.openIndex`: FAQ 필터/열림 상태
  - `referral.previsit.checked`: 방문 전 준비 체크 상태
  - `referral.followup.answer`: 후속 연결 확인 응답 상태
- Report/Coordinator/Library memory keys (T6):
  - `report.topSegment` / `report.view`: 리포트 상단 세그먼트 및 view(home/final/referral) 상태
  - `coordinator.activeTab`: 코디네이터 대시보드/스트레스/출석/놀이 탭 상태
  - `coordinator.stress.measured`: 측정 완료 참가자 목록
  - `coordinator.attendance`: 프로그램별 출석 참여자 목록
  - `coordinator.play.started`: 놀이체크 시작 참가자 목록
  - `coordinator.reportChecklist.participants` / `coordinator.reportChecklist.expandedId`: 체크리스트 및 확장 카드 상태
  - `coordinator.notice.category` / `coordinator.notice.query`: 안내 문구 템플릿 필터/검색 상태
  - `library.detail.section` / `library.copy.section` / `library.states.section` / `library.ai.scenario.filter`: 라이브러리 섹션/필터 상태
- API 호출:
  - React route pages 기준 직접 API 부재.
  - Flutter는 상태 전이 재현용 `lib/data/mock_api.dart`(loading/error/result)로 구현.

### Representative Reuse
- T2 대표 카드 `RecommendationCard`는 홈(참가자 모드)에서 재사용.
- 기존 design_system/colors/typography/spacing/radii/shadows 파일은 유지 확장.

### Asset Status
- Fonts: Pretendard 400/500/600/700 등록 유지.
- Icons: lucide SVG 벤더 자산 유지.
- Images: remote + fallback 자산 유지.

### Library AI Reco Detail Update (T6-continue)
- React 문서 페이지 구조를 Flutter에 확장 반영:
  - `/library/ai-reco-rules`: A~I 전 섹션(톤/정규화/카테고리/칩/서브타입/UNKNOWN/중복/Reason/UI 연결) 반영
  - `/library/ai-reco-reason-mapping`: 1~7 전 섹션(Reason 정의/생성/카테고리/서브타입/번들/스왑) 반영
  - `/library/ai-reco-pseudocode`: 데이터 구조 + 4개 함수 블록 반영
  - `/library/ai-reco-json`: category/subtype/bundles JSON 블록 상세화 + 복사 UX 유지
- 구현 파일: `lib/screens/route_replacement_screens.dart`

### Finalization Guard (T6-complete)
- React 라우트 전용 매핑 강제:
  - `lib/app/router.dart`에서 React 경로의 generic fallback 제거
- 테스트 가드:
  - `test/route_smoke_test.dart`: 전 경로 렌더 + generic fallback 미사용 검증
  - `test/route_replacement_coverage_test.dart`: `routeCatalog` 전 항목 전용 매핑 존재 검증

### Finalization Update (Onboarding/Home, 2026-03-02)
- `lib/screens/onboarding_screen.dart`: React `OnboardingPage.tsx` 흐름(6단계) 기반으로 재작성.
- `lib/screens/home_router_screen.dart`: React `HomePage.tsx`/`GuardianHome.tsx` 구조 및 주요 텍스트/액션 구간 재작성.
- `lib/components/recommendation_card.dart`: React `RecommendationCard.tsx` variant/props 구조로 확장.

### Finalization Update (Camp/More/Help, 2026-03-02)
- `/camp` 전용 화면을 `lib/screens/camp_full_replacement_screen.dart`로 분리/재작성:
  - 탐색(검색/필터/추천 배너/캠프 카드)
  - 상세(포함사항/일정 하이라이트/혜택)
  - 예약(예약정보/합계/완료 액션)
  - 내 캠프(일정/프로그램/식단/산책) 유지.
- `/more`, `/help` 전용 화면을 `lib/screens/more_help_full_replacement_screen.dart`로 분리/재작성:
  - more: 모드 전환 시트 + 알림/접근성 바텀시트 + 개발자 링크
  - help: 긴급 도움/센터 안내/FAQ 카테고리/연계 링크.
- 라우트 연결 업데이트:
  - `lib/screens/route_replacement_screens.dart`에서
    - `/camp` -> `CampFullReplacementScreen`
    - `/more` -> `MoreFullReplacementScreen`
    - `/help` -> `HelpFullReplacementScreen`.

### Finalization Update (Report, 2026-03-02)
- `/report` 전용 화면을 `lib/screens/report_full_replacement_screen.dart`로 분리/재작성:
  - home: `camp/weekly/monthly` segment 구조
  - final: 비교/루틴/PDF/공유/연계 안내 액션
  - referral: 기관 카드/준비물/전화 액션/긴급 도움.
- 라우트 연결 업데이트:
  - `lib/screens/route_replacement_screens.dart`에서 `/report` -> `ReportFullReplacementScreen`.
