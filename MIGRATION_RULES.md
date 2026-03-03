# Migration Rules (Absolute)

## Paths
- React source (read-only): `/Users/jeonghunkim/work/condition_note2`
- Flutter target (write-only for migration): `/Users/jeonghunkim/work/condition_note_flutter`
- Never create/modify/delete files under React source.

## Acceptance Gate (Current Continuation)
- Pixel diff 전략 중단 (T0~T2 자산은 유지).
- 합격 기준은 기능 누락 0:
  1. React 라우트 100% 대응
  2. 화면 구성요소 100% 존재
  3. 버튼/액션 100% 동작
  4. 상태/저장/데이터 흐름 동등
  5. 자산(폰트/아이콘/이미지) 누락 0

## Forbidden
- React 원본 수정 금지.
- 시각 회귀 도구 재도입 금지(Playwright/pixel diff/golden/1px tuning).
- 구조 재해석/리디자인/대규모 리팩토링 금지.
- 기능 누락 허용 금지.

## Required Fidelity
- 경로, 섹션, 버튼, 입력, 모달, 토스트, 상태 전이가 React 의미와 동일해야 한다.
- 동적 상태(loading/error/success/disabled) 분기 누락 금지.
- React가 localStorage/API를 직접 쓰지 않으면 Flutter도 동일 원칙(과도한 신규 저장/API 금지).

## Verification Protocol
1. `MIGRATION_INVENTORY.md` 기준 전체 라우트/요소 인벤토리 확정.
2. `MIGRATION_MAPPING.md`에 React 파일 -> Flutter 파일 대응 기록.
3. `MIGRATION_MISSING_CHECKLIST.md`의 unchecked 항목 0 유지.
4. `flutter analyze`, `flutter test` 통과.
5. 티켓 종료 시 React 원본 무변경 확인.

## Output Protocol (Codex)
- Keep chat output minimal; detailed work must be written to files.
- End each ticket with:
  - React dirty check: `git status --porcelain /Users/jeonghunkim/work/condition_note2`
  - If not empty: immediately revert React changes and record incident.
