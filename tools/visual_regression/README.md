# Visual Regression (T2)

## Install
```bash
cd /Users/jeonghunkim/work/condition_note_flutter/tools/visual_regression
npm install
```

## CARD_SHOT_1 (React element vs Flutter shot)
1. React capture (auto dev server):
```bash
REACT_MODE=auto REACT_BASE_URL='http://127.0.0.1:5173' REACT_START_CMD='cd /Users/jeonghunkim/work/condition_note2 && npm run dev -- --host 127.0.0.1 --port 5173' npm run capture:react
```
2. Build Flutter web release:
```bash
cd /Users/jeonghunkim/work/condition_note_flutter && flutter build web --release
```
3. Flutter capture (manual static server):
```bash
cd /Users/jeonghunkim/work/condition_note_flutter/build/web && python3 -m http.server 7357
# new shell
cd /Users/jeonghunkim/work/condition_note_flutter/tools/visual_regression && FLUTTER_MODE=manual FLUTTER_BASE_URL='http://127.0.0.1:7357' npm run capture:flutter
```
4. Compare (`threshold=0`):
```bash
cd /Users/jeonghunkim/work/condition_note_flutter/tools/visual_regression && npm run compare
```

## Outputs
- React: `baseline/react/CARD_SHOT_1__*.png`
- Flutter: `current/flutter/CARD_SHOT_1__*.png`
- Diff/report: `diff/CARD_SHOT_1__*.png`, `diff/report.json`
