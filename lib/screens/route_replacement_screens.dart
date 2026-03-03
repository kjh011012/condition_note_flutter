import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'camp_full_replacement_screen.dart';
import 'check_exact_replacement_screens.dart';
import 'more_help_full_replacement_screen.dart';
import 'report_full_replacement_screen.dart';
import 'upgraded_route_screens.dart';

import '../components/recommendation_card.dart';
import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';

Widget? buildRouteReplacementScreen({required String path, required Uri uri}) {
  if (path == '/check') {
    return const CheckHubExactReplacementScreen();
  }
  if (path == '/check/mind') {
    return const MindCheckExactReplacementScreen();
  }
  if (path == '/check/stress') {
    return const StressResultExactReplacementScreen();
  }
  if (path == '/check/brain') {
    return const BrainCheckExactReplacementScreen();
  }
  if (path == '/check/play') {
    return const PlayCheckExactReplacementScreen();
  }
  if (path == '/check/sleep') {
    return const SleepDetailReplacementScreen();
  }
  if (path == '/check/recommend') {
    return const TodayRecommendExactReplacementScreen();
  }

  if (path == '/daily/plan') {
    return const TodayPlanReplacementScreen();
  }
  if (path.startsWith('/daily/activity/')) {
    final String activityId = path.replaceFirst('/daily/activity/', '');
    return ActivityDetailReplacementScreen(activityId: activityId);
  }
  if (path.startsWith('/daily/progress/')) {
    final String activityId = path.replaceFirst('/daily/progress/', '');
    return ActivityProgressReplacementScreen(activityId: activityId);
  }
  if (path.startsWith('/daily/complete/')) {
    final String activityId = path.replaceFirst('/daily/complete/', '');
    return ActivityCompleteReplacementScreen(activityId: activityId);
  }
  if (path == '/daily/youtube-query') {
    return const YouTubeQueryReplacementScreen();
  }
  if (path == '/daily/youtube-results') {
    return YouTubeResultsReplacementScreen(
      query: uri.queryParameters['q'] ?? '시니어 스트레칭',
      forceError: uri.queryParameters['error'] == '1',
    );
  }
  if (path == '/daily/query-templates') {
    return const QueryTemplateLibraryReplacementScreen();
  }
  if (path == '/daily/food') {
    return const FoodIdeasReplacementScreen();
  }
  if (path == '/daily/weekly-insight') {
    return const WeeklyInsightReplacementScreen();
  }

  if (path == '/camp') {
    return const CampFullReplacementScreen();
  }
  if (path == '/camp/baseline') {
    return const BaselineChecklistReplacementScreen();
  }
  if (path == '/camp/measurement-gate') {
    return const MeasurementGateReplacementScreen();
  }
  if (path == '/camp/report-loading') {
    return const ReportLoadingReplacementScreen();
  }
  if (path == '/camp/report-export') {
    return const ReportExportReplacementScreen();
  }

  if (path == '/report') {
    return const ReportFullReplacementScreen();
  }
  if (path == '/more') {
    return const MoreFullReplacementScreen();
  }
  if (path == '/help') {
    return const HelpFullReplacementScreen();
  }

  if (path == '/coordinator') {
    return const CoordinatorHomeReplacementScreen();
  }
  if (path == '/coordinator/report-checklist') {
    return const CoordinatorReportChecklistReplacementScreen();
  }
  if (path == '/coordinator/notice-template') {
    return const CoordinatorNoticeTemplateReplacementScreen();
  }
  if (path == '/library/detail-spec') {
    return const LibraryDetailSpecReplacementScreen();
  }
  if (path == '/library/copy') {
    return const LibraryCopyReplacementScreen();
  }
  if (path == '/library/states') {
    return const LibraryStatesReplacementScreen();
  }
  if (path == '/library/ai-reco-rules') {
    return const LibraryAiRecoRulesReplacementScreen();
  }
  if (path == '/library/ai-reco-scenarios') {
    return const LibraryAiRecoScenariosReplacementScreen();
  }
  if (path == '/library/ai-reco-reason-mapping') {
    return const LibraryAiRecoReasonMappingReplacementScreen();
  }
  if (path == '/library/ai-reco-pseudocode') {
    return const LibraryAiRecoPseudocodeReplacementScreen();
  }
  if (path == '/library/ai-reco-json') {
    return const LibraryAiRecoJsonReplacementScreen();
  }
  if (path == '/referral/categories') {
    return const ReferralCategoryListReplacementScreen();
  }
  if (path == '/referral/pre-visit') {
    return const PreVisitChecklistReplacementScreen();
  }
  if (path == '/referral/follow-up') {
    return const FollowUpCheckReplacementScreen();
  }
  final Widget? upgraded = buildUpgradedRouteScreen(path: path, uri: uri);
  if (upgraded != null) {
    return upgraded;
  }
  return null;
}

class _CardSurface extends StatelessWidget {
  const _CardSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(AppSpacing.s16),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.title16.copyWith(color: AppColors.foreground),
    );
  }
}

class CheckHubReplacementScreen extends StatelessWidget {
  const CheckHubReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = <Map<String, String>>[
      <String, String>{
        'title': '측정 (기기/워치)',
        'desc': '혈압, 스트레스, 자율신경 점검',
        'path': '/check/stress',
      },
      <String, String>{
        'title': '마음 체크',
        'desc': '기분, 불안, 의욕 간단 체크',
        'path': '/check/mind',
      },
      <String, String>{
        'title': '두뇌 놀이',
        'desc': '기억, 집중, 반응 놀이형 체크',
        'path': '/check/brain',
      },
      <String, String>{
        'title': '두뇌·마음 놀이체크',
        'desc': '진행자와 함께하는 카드 놀이 점검',
        'path': '/check/play',
      },
      <String, String>{
        'title': '오늘 추천',
        'desc': '운동 · 명상 · 식단 추천 보기',
        'path': '/check/recommend',
      },
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '오늘 체크',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.25,
          backgroundColor: AppColors.muted,
          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
          borderRadius: BorderRadius.circular(6),
        ),
        const SizedBox(height: 4),
        Text(
          '4개 중 1개 완료',
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 12),
        ...items.map((Map<String, String> item) {
          final bool completed = item['path'] == '/check/stress';
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: InkWell(
                onTap: () => Navigator.pushNamed(context, item['path']!),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: <Widget>[
                              Text(
                                item['title']!,
                                style: AppTypography.title15.copyWith(
                                  color: AppColors.foreground,
                                ),
                              ),
                              if (completed)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '완료',
                                    style: AppTypography.body11.copyWith(
                                      color: const Color(0xFF15803D),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['desc']!,
                            style: AppTypography.body13.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: AppColors.mutedForeground,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class MindCheckReplacementScreen extends StatefulWidget {
  const MindCheckReplacementScreen({super.key});

  @override
  State<MindCheckReplacementScreen> createState() =>
      _MindCheckReplacementScreenState();
}

class _MindCheckReplacementScreenState
    extends State<MindCheckReplacementScreen> {
  int mood = 6;
  int anxiety = 3;
  int motivation = 7;
  bool resultMode = false;

  int get _energyScore =>
      ((mood + (10 - anxiety) + motivation) / 3 * 10).round();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '마음 체크',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        if (!resultMode) ...<Widget>[
          _sliderCard(
            '기분',
            mood.toDouble(),
            (double v) => setState(() => mood = v.round()),
            '매우 안 좋음',
            '매우 좋음',
          ),
          const SizedBox(height: 8),
          _sliderCard(
            '불안·걱정',
            anxiety.toDouble(),
            (double v) => setState(() => anxiety = v.round()),
            '전혀 없음',
            '매우 심함',
          ),
          const SizedBox(height: 8),
          _sliderCard(
            '의욕·활력',
            motivation.toDouble(),
            (double v) => setState(() => motivation = v.round()),
            '전혀 없음',
            '매우 높음',
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => setState(() => resultMode = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
            ),
            child: const Text('저장하기'),
          ),
        ] else ...<Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '마음 에너지',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_energyScore점',
                  style: AppTypography.h1.copyWith(color: AppColors.foreground),
                ),
                const SizedBox(height: 8),
                Text(
                  anxiety >= 8 || mood <= 2
                      ? '필요하면 도움을 받을 수 있어요.'
                      : '오늘 마음 상태를 기록했어요.',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ],
            ),
          ),
          if (anxiety >= 8 || mood <= 2) ...<Widget>[
            const SizedBox(height: 8),
            _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '긴급 도움',
                    style: AppTypography.title15.copyWith(
                      color: const Color(0xFF991B1B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      OutlinedButton(
                        onPressed: () => _showCallDialog(context, '109'),
                        child: const Text('109 연결'),
                      ),
                      OutlinedButton(
                        onPressed: () => _showCallDialog(context, '1577-0199'),
                        child: const Text('1577-0199 연결'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              OutlinedButton(
                onPressed: () => setState(() => resultMode = false),
                child: const Text('다시 체크하기'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/check'),
                child: const Text('체크 화면으로'),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _sliderCard(
    String title,
    double value,
    ValueChanged<double> onChanged,
    String leftLabel,
    String rightLabel,
  ) {
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(title, style: AppTypography.title15),
              const Spacer(),
              Text(
                value.toInt().toString(),
                style: AppTypography.title16.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          Slider(
            value: value,
            min: 0,
            max: 10,
            divisions: 10,
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  leftLabel,
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  rightLabel,
                  textAlign: TextAlign.end,
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCallDialog(BuildContext context, String number) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('전화 연결'),
          content: Text('$number 으로 연결할까요?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  this.context,
                ).showSnackBar(SnackBar(content: Text('$number 연결을 시도합니다.')));
              },
              child: const Text('확인'),
            ),
          ],
        );
      },
    );
  }
}

class StressResultReplacementScreen extends StatefulWidget {
  const StressResultReplacementScreen({super.key});

  @override
  State<StressResultReplacementScreen> createState() =>
      _StressResultReplacementScreenState();
}

class _StressResultReplacementScreenState
    extends State<StressResultReplacementScreen> {
  bool coldHands = false;
  bool moved = false;
  bool qualitySubmitted = false;

  String get reliability {
    if (coldHands && moved) return '낮음';
    if (coldHands || moved) return '보통';
    return '높음';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '스트레스 측정 결과',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('오늘의 스트레스'),
              const SizedBox(height: 4),
              Text(
                '기준선 대비 +12%',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              if (qualitySubmitted) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  '측정 신뢰도: $reliability',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (!qualitySubmitted)
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('측정 신뢰도 확인'),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('손이 차가웠나요?'),
                  value: coldHands,
                  onChanged: (bool? value) =>
                      setState(() => coldHands = value ?? false),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('측정 중 움직였나요?'),
                  value: moved,
                  onChanged: (bool? value) =>
                      setState(() => moved = value ?? false),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => qualitySubmitted = true),
                  child: const Text('확인 완료'),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('측정 지표'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const <Widget>[
                  _MetricChip(label: '혈압 128/82'),
                  _MetricChip(label: '신체 스트레스 58'),
                  _MetricChip(label: '정신 스트레스 65'),
                  _MetricChip(label: '피로도 72'),
                  _MetricChip(label: '자율신경(HRV) 45'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              onPressed: () => _showExplainSheet(context),
              child: const Text('왜 이렇게 나왔나요?'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/daily/youtube-query'),
              child: const Text('YouTube 추천'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/daily/plan'),
              child: const Text('오늘 계획'),
            ),
          ],
        ),
      ],
    );
  }

  void _showExplainSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Text('왜 이렇게 나왔나요?', style: AppTypography.h2),
              const SizedBox(height: 8),
              const Text('수면 부족 → 회복 부족 → 피로 누적 → 스트레스 증가 → 자율신경 영향'),
              const SizedBox(height: 8),
              const Text('비유: 충전이 부족하면 엔진이 과열될 수 있어요.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('닫기'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BrainCheckReplacementScreen extends StatefulWidget {
  const BrainCheckReplacementScreen({super.key});

  @override
  State<BrainCheckReplacementScreen> createState() =>
      _BrainCheckReplacementScreenState();
}

class _BrainCheckReplacementScreenState
    extends State<BrainCheckReplacementScreen> {
  String step = 'hub';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '두뇌 놀이',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        if (step == 'hub') ...<Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('오늘의 두뇌 놀이'),
                const SizedBox(height: 4),
                Text(
                  '약 5분 소요 · 4가지 미니 게임',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const <Widget>[
                    _MetricChip(label: '같은 그림 찾기'),
                    _MetricChip(label: '색-단어 반응'),
                    _MetricChip(label: '순서 맞추기'),
                    _MetricChip(label: '길 찾기'),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => setState(() => step = 'result'),
                  child: const Text('전체 놀이 시작'),
                ),
              ],
            ),
          ),
        ] else ...<Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('두뇌 컨디션'),
                const SizedBox(height: 4),
                Text(
                  '보통 (67점)',
                  style: AppTypography.h1.copyWith(color: AppColors.foreground),
                ),
                const SizedBox(height: 8),
                Text(
                  '최근 7일 평균 대비 -3점',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('영역별 컨디션'),
                const SizedBox(height: 8),
                ...const <Widget>[
                  _ProgressRow(
                    label: '기억',
                    score: 72,
                    color: Color(0xFF22C55E),
                  ),
                  _ProgressRow(
                    label: '집중',
                    score: 58,
                    color: Color(0xFF0EA5E9),
                  ),
                  _ProgressRow(
                    label: '반응',
                    score: 78,
                    color: Color(0xFFF59E0B),
                  ),
                  _ProgressRow(
                    label: '순서·계획',
                    score: 60,
                    color: Color(0xFF7C3AED),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('참고 안내'),
                const SizedBox(height: 4),
                Text('지속 하락 시 치매안심센터 조기 선별 안내 가능', style: AppTypography.body13),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: () => _showCenterDialog(context),
                      child: const Text('1899-9988 연결'),
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/plan'),
                      child: const Text('오늘 계획'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  void _showCenterDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('치매안심센터 연결'),
          content: const Text('1899-9988 연결을 진행할까요?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('취소'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  this.context,
                ).showSnackBar(const SnackBar(content: Text('전화 연결을 준비합니다.')));
              },
              child: const Text('연결'),
            ),
          ],
        );
      },
    );
  }
}

class PlayCheckReplacementScreen extends StatefulWidget {
  const PlayCheckReplacementScreen({super.key});

  @override
  State<PlayCheckReplacementScreen> createState() =>
      _PlayCheckReplacementScreenState();
}

class _PlayCheckReplacementScreenState
    extends State<PlayCheckReplacementScreen> {
  String step = 'intro';
  int memoryScore = 7;
  int attentionScore = 6;
  int flexScore = 7;
  int consistencyScore = 8;
  int moodScore = 7;
  int energyScore = 6;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '두뇌·마음 놀이체크',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        if (step == 'intro')
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('진행자와 시작'),
                const SizedBox(height: 4),
                Text(
                  '두뇌/정서 4개씩 영역 체크',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () => setState(() => step = 'input'),
                      child: const Text('코디네이터 입력'),
                    ),
                    OutlinedButton(
                      onPressed: () => setState(() => step = 'result'),
                      child: const Text('QR/결과 보기'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (step == 'input') ...<Widget>[
          _stepperCard(
            '기억',
            memoryScore,
            (int v) => setState(() => memoryScore = v),
          ),
          const SizedBox(height: 8),
          _stepperCard(
            '집중',
            attentionScore,
            (int v) => setState(() => attentionScore = v),
          ),
          const SizedBox(height: 8),
          _stepperCard(
            '전환',
            flexScore,
            (int v) => setState(() => flexScore = v),
          ),
          const SizedBox(height: 8),
          _stepperCard(
            '일관성',
            consistencyScore,
            (int v) => setState(() => consistencyScore = v),
          ),
          const SizedBox(height: 8),
          _stepperCard(
            '정서 활력',
            moodScore,
            (int v) => setState(() => moodScore = v),
          ),
          const SizedBox(height: 8),
          _stepperCard(
            '참여 에너지',
            energyScore,
            (int v) => setState(() => energyScore = v),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => setState(() => step = 'result'),
            child: const Text('입력 완료 · 결과 보기'),
          ),
        ],
        if (step == 'result')
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('오늘의 두뇌·마음 컨디션'),
                const SizedBox(height: 8),
                Text(
                  '두뇌 ${((memoryScore + attentionScore + flexScore + consistencyScore) / 4 * 10).round()} / 정서 ${((moodScore + energyScore) / 2 * 10).round()}',
                  style: AppTypography.title16.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '오늘 추천: 숲길 산책 20분',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/plan'),
                      child: const Text('오늘 계획 시작'),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/youtube-query'),
                      child: const Text('YouTube 추천'),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _stepperCard(String label, int value, ValueChanged<int> onChanged) {
    return _CardSurface(
      child: Row(
        children: <Widget>[
          Expanded(child: Text(label, style: AppTypography.title15)),
          IconButton(
            onPressed: value > 1 ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          SizedBox(
            width: 28,
            child: Text(
              value.toString(),
              textAlign: TextAlign.center,
              style: AppTypography.title16.copyWith(color: AppColors.primary),
            ),
          ),
          IconButton(
            onPressed: value < 10 ? () => onChanged(value + 1) : null,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}

class SleepDetailReplacementScreen extends StatelessWidget {
  const SleepDetailReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '수면 상세',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('어젯밤 수면'),
              const SizedBox(height: 8),
              Text(
                '5.2시간',
                style: AppTypography.h1.copyWith(color: AppColors.foreground),
              ),
              Text(
                '취침 23:40 · 기상 05:52 · 각성 3회',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const <Widget>[
              _SectionTitle('수면 단계'),
              SizedBox(height: 8),
              _ProgressRow(label: '깊은 수면', score: 15, color: Color(0xFF0E4B2E)),
              _ProgressRow(label: '렘 수면', score: 20, color: Color(0xFF1B7A4B)),
              _ProgressRow(label: '얕은 수면', score: 45, color: Color(0xFF86EFAC)),
              _ProgressRow(label: '각성', score: 20, color: Color(0xFFFDE68A)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('오늘 추천'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('카페인 오후 2시 이후 자제'),
                  ),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text('저녁 스트레칭 10분'),
                  ),
                  ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/daily/youtube-query'),
                    child: const Text('취침 전 명상 가이드'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TodayRecommendReplacementScreen extends StatefulWidget {
  const TodayRecommendReplacementScreen({super.key});

  @override
  State<TodayRecommendReplacementScreen> createState() =>
      _TodayRecommendReplacementScreenState();
}

class _TodayRecommendReplacementScreenState
    extends State<TodayRecommendReplacementScreen> {
  String section = 'body';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '오늘의 추천',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        SegmentedButton<String>(
          selected: <String>{section},
          showSelectedIcon: false,
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(value: 'body', label: Text('몸')),
            ButtonSegment<String>(value: 'mind', label: Text('마음')),
            ButtonSegment<String>(value: 'food', label: Text('식단')),
          ],
          onSelectionChanged: (Set<String> values) =>
              setState(() => section = values.first),
        ),
        const SizedBox(height: 12),
        if (section == 'body' || section == 'mind')
          const RecommendationCard(
            visualState: RecommendationVisualState.normal,
            enableInteractions: true,
          )
        else
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('오늘의 식사 아이디어'),
                const SizedBox(height: 8),
                ...const <String>[
                  '아침: 따뜻한 오트밀 & 제철 과일',
                  '점심: 현미밥 & 된장찌개 정식',
                  '저녁: 수면에 좋은 가벼운 저녁',
                ].map(
                  (String text) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(text, style: AppTypography.body13),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('AI YouTube 추천'),
              const SizedBox(height: 6),
              Text(
                '오늘 상태에 맞는 검색어 3개를 추천해 드려요.',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
                child: const Text('YouTube 추천 보기'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DailyActivitySpec {
  const _DailyActivitySpec({
    required this.id,
    required this.title,
    required this.reason,
    required this.durationMinutes,
    required this.intensity,
    required this.category,
    required this.icon,
    required this.whyRecommend,
    required this.howTo,
    required this.hasYoutube,
    this.caution,
  });

  final String id;
  final String title;
  final String reason;
  final int durationMinutes;
  final String intensity;
  final String category;
  final IconData icon;
  final String whyRecommend;
  final List<String> howTo;
  final bool hasYoutube;
  final String? caution;
}

const String _dailyPlanIdsKey = 'daily.plan.ids';
const String _dailyCompletedCountKey = 'daily.completed.count';
const String _dailyCompletedLastTitleKey = 'daily.completed.lastTitle';

String _dailyElapsedKey(String id) => 'daily.elapsed.$id';
String _dailyFeedbackKey(String id) => 'daily.feedback.$id';

const Map<String, _DailyActivitySpec> _dailyCatalog =
    <String, _DailyActivitySpec>{
      'auto-1': _DailyActivitySpec(
        id: 'auto-1',
        title: '가벼운 산책 20분',
        reason: '수면이 짧았을 때 가벼운 걷기가 리듬 회복에 도움이 될 수 있어요',
        durationMinutes: 20,
        intensity: '가벼움',
        category: '산책',
        icon: Icons.directions_walk,
        whyRecommend:
            '어제 수면이 짧아서(5.2시간) 오늘 몸의 충전이 덜 됐을 수 있어요. '
            '가벼운 걷기는 햇빛과 함께 리듬 회복에 도움이 될 수 있어요. 점심 전에 하면 더 좋아요.',
        howTo: <String>[
          '편한 신발을 신으세요',
          '가까운 공원이나 마을길을 걸어보세요',
          '빠르게 걷지 않아도 괜찮아요',
          '중간에 쉬어도 괜찮아요',
        ],
        hasYoutube: false,
        caution: '무릎이나 허리가 아프면 멈추고 쉬세요.',
      ),
      'add-1': _DailyActivitySpec(
        id: 'add-1',
        title: '호흡 명상 10분',
        reason: '스트레스가 높을 때 호흡 명상이 마음을 안정시킬 수 있어요',
        durationMinutes: 10,
        intensity: '가벼움',
        category: '명상',
        icon: Icons.self_improvement,
        whyRecommend:
            '오늘 스트레스 지수가 62점으로 평소보다 높아요. 호흡에 집중하면 마음이 안정될 수 있어요. '
            '조용한 곳에서 편하게 해보세요.',
        howTo: <String>[
          '편한 자세로 앉으세요',
          '눈을 감고 코로 천천히 숨을 쉬세요',
          '4초 들이쉬고, 4초 내쉬어 보세요',
          '생각이 떠올라도 괜찮아요. 다시 숨에 집중하세요',
        ],
        hasYoutube: true,
      ),
      'add-2': _DailyActivitySpec(
        id: 'add-2',
        title: '아침 스트레칭 8분',
        reason: '몸이 뻣뻣하면 가벼운 스트레칭이 혈액 순환에 도움이 될 수 있어요',
        durationMinutes: 8,
        intensity: '가벼움',
        category: '운동',
        icon: Icons.fitness_center,
        whyRecommend:
            '수면이 짧으면 몸이 뻣뻣할 수 있어요. '
            '가벼운 스트레칭이 혈액 순환과 활력에 도움이 될 수 있어요.',
        howTo: <String>[
          '일어나서 팔을 위로 쭉 뻗으세요',
          '좌우로 천천히 몸을 돌려보세요',
          '다리를 편 채 앞으로 천천히 숙여보세요',
          '아프지 않은 범위까지만 해주세요',
        ],
        hasYoutube: true,
      ),
      'add-3': _DailyActivitySpec(
        id: 'add-3',
        title: '의자 체조 10분',
        reason: '앉아서 할 수 있는 간단한 체조예요',
        durationMinutes: 10,
        intensity: '가벼움',
        category: '체조',
        icon: Icons.accessibility_new,
        whyRecommend:
            '앉아서 할 수 있는 간단한 체조예요. '
            '활동량을 늘리고 싶지만 외출이 어려울 때 도움이 될 수 있어요.',
        howTo: <String>[
          '등받이가 있는 의자에 앉으세요',
          '팔을 위로 올렸다 내리세요',
          '발목을 돌려주세요',
          '무릎을 번갈아 올려보세요',
        ],
        hasYoutube: true,
      ),
    };

const List<String> _dailyAddableIds = <String>['add-1', 'add-2', 'add-3'];

_DailyActivitySpec _activityFor(String id) =>
    _dailyCatalog[id] ?? _dailyCatalog['auto-1']!;

List<String> _readDailyPlanIds(AppState appState) {
  final Object? raw = appState.readMemory(_dailyPlanIdsKey);
  if (raw is List) {
    final List<String> ids = raw
        .whereType<String>()
        .where(_dailyCatalog.containsKey)
        .toList();
    if (ids.isNotEmpty) {
      if (!ids.contains('auto-1')) ids.insert(0, 'auto-1');
      return ids.take(3).toList();
    }
  }
  return <String>['auto-1'];
}

void _writeDailyPlanIds(AppState appState, List<String> ids) {
  appState.writeMemory(_dailyPlanIdsKey, List<String>.from(ids));
}

class TodayPlanReplacementScreen extends StatefulWidget {
  const TodayPlanReplacementScreen({super.key});

  @override
  State<TodayPlanReplacementScreen> createState() =>
      _TodayPlanReplacementScreenState();
}

class _TodayPlanReplacementScreenState
    extends State<TodayPlanReplacementScreen> {
  bool _loaded = false;
  List<String> _planIds = <String>['auto-1'];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    _planIds = _readDailyPlanIds(appState);
  }

  List<_DailyActivitySpec> get _plans => _planIds.map(_activityFor).toList();

  int get _totalMinutes => _plans.fold<int>(
    0,
    (int total, _DailyActivitySpec plan) => total + plan.durationMinutes,
  );

  void _addPlan(String id) {
    if (_planIds.length >= 3 || _planIds.contains(id)) return;
    setState(() => _planIds = <String>[..._planIds, id]);
    final AppState appState = AppStateScope.of(context);
    _writeDailyPlanIds(appState, _planIds);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('오늘 계획에 추가했어요')));
  }

  void _removePlan(String id) {
    if (id == 'auto-1') return;
    setState(() => _planIds.remove(id));
    final AppState appState = AppStateScope.of(context);
    _writeDailyPlanIds(appState, _planIds);
  }

  void _openAddSheet() {
    final List<_DailyActivitySpec> available = _dailyAddableIds
        .where((String id) => !_planIds.contains(id))
        .map(_activityFor)
        .toList();
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext modalContext) {
        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('추가할 활동 선택', style: AppTypography.h2),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(modalContext),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              if (available.isEmpty)
                Text(
                  '추가할 수 있는 활동이 없어요',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ...available.map(((_DailyActivitySpec plan) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.primary,
                    child: Icon(plan.icon, size: 18),
                  ),
                  title: Text(plan.title, style: AppTypography.title15),
                  subtitle: Text(
                    '${plan.durationMinutes}분 · ${plan.intensity}',
                    style: AppTypography.body12,
                  ),
                  trailing: const Icon(Icons.add),
                  onTap: () {
                    Navigator.pop(modalContext);
                    _addPlan(plan.id);
                  },
                );
              })),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '오늘의 계획',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        Text(
          '오늘 상태를 기반으로 한 가지를 추천해 드렸어요. 최대 3개까지 추가할 수 있어요.',
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        ..._plans.asMap().entries.map((
          MapEntry<int, _DailyActivitySpec> entry,
        ) {
          final int index = entry.key;
          final _DailyActivitySpec plan = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppRadii.r16),
                boxShadow: AppShadows.card,
                border: index == 0
                    ? Border.all(color: AppColors.primary)
                    : null,
              ),
              padding: const EdgeInsets.all(AppSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.primary,
                        child: Icon(plan.icon, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Wrap(
                              spacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Text(plan.title, style: AppTypography.title15),
                                if (index == 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      '추천',
                                      style: AppTypography.body11.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${plan.durationMinutes}분 · ${plan.intensity}',
                              style: AppTypography.body11.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (index > 0)
                        IconButton(
                          onPressed: () => _removePlan(plan.id),
                          icon: const Icon(Icons.close, size: 16),
                        ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppRadii.r12),
                    ),
                    child: Text(
                      '왜 추천? ${plan.reason}',
                      style: AppTypography.body12.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      '/daily/activity/${plan.id}',
                    ),
                    icon: const Icon(Icons.chevron_right),
                    label: const Text('자세히 보기'),
                  ),
                ],
              ),
            ),
          );
        }),
        if (_plans.length < 3)
          OutlinedButton.icon(
            onPressed: _openAddSheet,
            icon: const Icon(Icons.add),
            label: Text('계획 추가하기 (${_plans.length}/3)'),
          ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '오늘 예상 소요: 약 $_totalMinutes분',
                style: AppTypography.title15.copyWith(
                  color: const Color(0xFF0E4B2E),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '완료하면 자동으로 기록되고, 홈 리듬 카드에 반영돼요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => Navigator.pushNamed(
            context,
            '/daily/activity/${_plans.first.id}',
          ),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: const Text('오늘 계획 시작하기'),
        ),
      ],
    );
  }
}

class ActivityDetailReplacementScreen extends StatelessWidget {
  const ActivityDetailReplacementScreen({super.key, required this.activityId});

  final String activityId;

  @override
  Widget build(BuildContext context) {
    final _DailyActivitySpec activity = _activityFor(activityId);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '활동 상세',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  CircleAvatar(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.primary,
                    radius: 24,
                    child: Icon(activity.icon, size: 24),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          activity.title,
                          style: AppTypography.h2.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                        Text(
                          activity.category,
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  _MetricChip(label: '${activity.durationMinutes}분'),
                  _MetricChip(label: activity.intensity),
                ],
              ),
              if (activity.caution != null) ...<Widget>[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF9C3),
                    borderRadius: BorderRadius.circular(AppRadii.r12),
                  ),
                  child: Text(
                    activity.caution!,
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFFA16207),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('왜 추천했나요?'),
              const SizedBox(height: 8),
              Text(
                activity.whyRecommend,
                style: AppTypography.body13.copyWith(
                  color: AppColors.foreground,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '수면/활동/스트레스 데이터 기반 추천이며, 의학적 처방이 아닙니다.',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('이렇게 해보세요'),
              const SizedBox(height: 8),
              ...activity.howTo.asMap().entries.map((
                MapEntry<int, String> entry,
              ) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.primary,
                        child: Text(
                          '${entry.key + 1}',
                          style: AppTypography.body11,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(entry.value, style: AppTypography.body13),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '완료하면 자동으로 체크되고, 오늘의 리듬 카드에 반영돼요.',
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF0E4B2E),
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (activity.hasYoutube)
          OutlinedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/daily/youtube-query'),
            child: const Text('YouTube로 보기'),
          ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () =>
              Navigator.pushNamed(context, '/daily/progress/$activityId'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: const Text('시작하기'),
        ),
      ],
    );
  }
}

class ActivityProgressReplacementScreen extends StatefulWidget {
  const ActivityProgressReplacementScreen({
    super.key,
    required this.activityId,
  });

  final String activityId;

  @override
  State<ActivityProgressReplacementScreen> createState() =>
      _ActivityProgressReplacementScreenState();
}

class _ActivityProgressReplacementScreenState
    extends State<ActivityProgressReplacementScreen> {
  Timer? _timer;
  bool _initialized = false;
  AppState? _appState;
  int _elapsed = 0;
  bool _isPaused = false;
  bool _isOffline = false;

  _DailyActivitySpec get _activity => _activityFor(widget.activityId);
  int get _totalSeconds => _activity.durationMinutes * 60;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appState ??= AppStateScope.of(context);
    if (_initialized) return;
    _initialized = true;
    final Object? storedElapsed = _appState!.readMemory(
      _dailyElapsedKey(widget.activityId),
    );
    if (storedElapsed is int && storedElapsed >= 0) {
      _elapsed = storedElapsed.clamp(0, _totalSeconds);
    }
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _persistElapsed();
    super.dispose();
  }

  void _persistElapsed() {
    _appState?.writeMemory(_dailyElapsedKey(widget.activityId), _elapsed);
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (_isPaused) return;
      setState(() {
        _elapsed = (_elapsed + 1).clamp(0, _totalSeconds);
      });
      _persistElapsed();
      if (_elapsed >= _totalSeconds) {
        timer.cancel();
        _finishActivity();
      }
    });
  }

  String _formatTime(int sec) {
    final int minute = sec ~/ 60;
    final int second = sec % 60;
    return '${minute.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}';
  }

  void _finishActivity() {
    _timer?.cancel();
    _persistElapsed();
    if (!mounted) return;
    Navigator.pushReplacementNamed(
      context,
      '/daily/complete/${widget.activityId}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final int remain = (_totalSeconds - _elapsed).clamp(0, _totalSeconds);
    final double progress = (_elapsed / _totalSeconds).clamp(0, 1);
    return Column(
      children: <Widget>[
        if (_isOffline)
          Container(
            width: double.infinity,
            color: const Color(0xFF374151),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const <Widget>[
                Text(
                  '오프라인이에요',
                  style: TextStyle(color: Colors.white, fontSize: 13),
                ),
                SizedBox(height: 2),
                Text(
                  '기록은 저장 중이에요. 연결되면 자동 전송해요.',
                  style: TextStyle(color: Color(0x99FFFFFF), fontSize: 11),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: <Widget>[
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.primary,
                child: Icon(_activity.icon, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _activity.title,
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: Stack(
                      fit: StackFit.expand,
                      children: <Widget>[
                        CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 8,
                          backgroundColor: AppColors.muted,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                _formatTime(remain),
                                style: AppTypography.h1.copyWith(
                                  color: AppColors.foreground,
                                ),
                              ),
                              Text(
                                '남은 시간',
                                style: AppTypography.body12.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isPaused ? '일시정지 중이에요' : '진행 중이에요, 잘 하고 계세요!',
                    style: AppTypography.title16.copyWith(
                      color: _isPaused
                          ? const Color(0xFFF59E0B)
                          : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_formatTime(_elapsed)} 경과',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: <Widget>[
                      ElevatedButton.icon(
                        onPressed: () => setState(() => _isPaused = !_isPaused),
                        icon: Icon(_isPaused ? Icons.play_arrow : Icons.pause),
                        label: Text(_isPaused ? '다시 시작' : '일시정지'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _confirmEnd(context),
                        icon: const Icon(Icons.stop),
                        label: const Text('종료'),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () => setState(() => _isOffline = !_isOffline),
                    child: const Text('오프라인 상태 전환'),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Text(
            '중간에 멈춰도 기록은 저장돼요. 무리하지 마세요.',
            style: AppTypography.body12.copyWith(
              color: AppColors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Future<void> _confirmEnd(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('지금 끝낼까요?'),
          content: Text('${_formatTime(_elapsed)} 진행했어요. 지금까지 한 만큼 기록돼요.'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('계속하기'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('완료하기'),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      _finishActivity();
    }
  }
}

class ActivityCompleteReplacementScreen extends StatefulWidget {
  const ActivityCompleteReplacementScreen({
    super.key,
    required this.activityId,
  });

  final String activityId;

  @override
  State<ActivityCompleteReplacementScreen> createState() =>
      _ActivityCompleteReplacementScreenState();
}

class _ActivityCompleteReplacementScreenState
    extends State<ActivityCompleteReplacementScreen> {
  int? _moodRating;
  String? _bodyFeeling;
  bool _saved = false;

  _DailyActivitySpec get _activity => _activityFor(widget.activityId);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '활동 완료',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            children: <Widget>[
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.primary,
                child: const Icon(Icons.check, size: 30),
              ),
              const SizedBox(height: 10),
              Text(
                '잘 하셨어요!',
                style: AppTypography.h1.copyWith(color: AppColors.foreground),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(_activity.icon, size: 16, color: AppColors.primary),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '${_activity.title} 완료',
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('어땠나요?'),
              Text(
                '하나만 골라주세요',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List<Widget>.generate(5, (int index) {
                  final int value = index + 1;
                  final String emoji = <String>[
                    '😣',
                    '😐',
                    '🙂',
                    '😊',
                    '😄',
                  ][index];
                  final bool selected = _moodRating == value;
                  return InkWell(
                    onTap: () => setState(() => _moodRating = value),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.secondary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppRadii.r12),
                      ),
                      child: Text(emoji, style: const TextStyle(fontSize: 28)),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('오늘 몸 느낌'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                    <Map<String, String>>[
                      <String, String>{'key': 'good', 'label': '좋음 💪'},
                      <String, String>{'key': 'normal', 'label': '보통 🤚'},
                      <String, String>{'key': 'tired', 'label': '피곤 😴'},
                    ].map((Map<String, String> item) {
                      final bool selected = _bodyFeeling == item['key'];
                      return ChoiceChip(
                        label: Text(item['label']!),
                        selected: selected,
                        onSelected: (_) => setState(
                          () => _bodyFeeling = selected ? null : item['key'],
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '저장하면 홈 화면의 리듬 카드에 "오늘 계획 1개 완료"가 표시돼요.',
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF0E4B2E),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: _saved ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
          ),
          child: Text(_saved ? '저장 완료' : '저장하기'),
        ),
        if (!_saved)
          TextButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (Route<dynamic> route) => false,
            ),
            child: const Text('건너뛰기'),
          ),
      ],
    );
  }

  void _save() {
    final AppState appState = AppStateScope.of(context);
    final Object? current = appState.readMemory(_dailyCompletedCountKey);
    final int completedCount = current is int ? current : 0;
    appState.writeMemory(_dailyCompletedCountKey, completedCount + 1);
    appState.writeMemory(_dailyCompletedLastTitleKey, _activity.title);
    appState.writeMemory(_dailyElapsedKey(widget.activityId), 0);
    appState.writeMemory(
      _dailyFeedbackKey(widget.activityId),
      <String, Object?>{'moodRating': _moodRating, 'bodyFeeling': _bodyFeeling},
    );

    setState(() => _saved = true);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('저장했어요! 오늘 계획 1개 완료')));
    Future<void>.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/',
        (Route<dynamic> route) => false,
      );
    });
  }
}

class YouTubeQueryReplacementScreen extends StatefulWidget {
  const YouTubeQueryReplacementScreen({super.key});

  @override
  State<YouTubeQueryReplacementScreen> createState() =>
      _YouTubeQueryReplacementScreenState();
}

class _YouTubeQueryReplacementScreenState
    extends State<YouTubeQueryReplacementScreen> {
  String category = 'exercise';

  static const Map<String, Map<String, Object>>
  _categories = <String, Map<String, Object>>{
    'exercise': <String, Object>{
      'label': '운동',
      'icon': Icons.fitness_center_outlined,
      'queries': <Map<String, String>>[
        <String, String>{
          'title': '의자 스트레칭 5분 목 어깨 풀기',
          'subtitle': '가장 짧고 쉬운 버전',
        },
        <String, String>{'title': '가벼운 유산소 10분 집에서', 'subtitle': '실내에서 하는 대안'},
        <String, String>{
          'title': '시니어 전신 스트레칭 10분 따라하기',
          'subtitle': '조금 더 충분한 버전',
        },
      ],
    },
    'meditation': <String, Object>{
      'label': '명상',
      'icon': Icons.air_rounded,
      'queries': <Map<String, String>>[
        <String, String>{'title': '5분 호흡 명상', 'subtitle': '가장 짧고 쉬운 버전'},
        <String, String>{'title': '바디스캔 명상 10분', 'subtitle': '긴장 완화 대안'},
        <String, String>{'title': '마음챙김 명상 10분', 'subtitle': '조금 더 충분한 버전'},
      ],
    },
    'diet': <String, Object>{
      'label': '식단',
      'icon': Icons.restaurant_outlined,
      'queries': <Map<String, String>>[
        <String, String>{'title': '자연식 아침 간단 레시피', 'subtitle': '속 편한 시작'},
        <String, String>{'title': '따뜻한 죽 레시피 10분', 'subtitle': '부담 없는 대안'},
        <String, String>{'title': '가벼운 저녁 수프 레시피', 'subtitle': '수면 전 추천'},
      ],
    },
    'sleep': <String, Object>{
      'label': '수면루틴',
      'icon': Icons.bedtime_outlined,
      'queries': <Map<String, String>>[
        <String, String>{'title': '취침 전 스트레칭 5분', 'subtitle': '가장 짧고 쉬운 버전'},
        <String, String>{'title': '수면 준비 호흡 5분', 'subtitle': '호흡 중심 대안'},
        <String, String>{'title': '잠들기 전 10분 수면 루틴', 'subtitle': '조금 더 충분한 버전'},
      ],
    },
  };

  static const List<Map<String, Object>> _stateChips = <Map<String, Object>>[
    <String, Object>{
      'label': '수면 ▲ 주의',
      'warning': true,
      'icon': Icons.bedtime_outlined,
    },
    <String, Object>{
      'label': '활동 – 보통',
      'warning': false,
      'icon': Icons.accessibility_new_rounded,
    },
    <String, Object>{
      'label': '피로 ▲ 주의',
      'warning': true,
      'icon': Icons.bolt_rounded,
    },
    <String, Object>{
      'label': '스트레스 – 보통',
      'warning': false,
      'icon': Icons.psychology_alt_outlined,
    },
    <String, Object>{
      'label': '리듬 ▲ 주의',
      'warning': true,
      'icon': Icons.show_chart_rounded,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Map<String, Object> cat = _categories[category]!;
    final List<Map<String, String>> queries =
        (cat['queries'] as List<Map<String, String>>);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              'YouTube 추천',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(0),
          ),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.open_in_new_rounded,
                size: 14,
                color: Color(0xFFDC2626),
              ),
              const SizedBox(width: 4),
              Text(
                '외부(YouTube)로 이동합니다.',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFFDC2626),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.auto_awesome_outlined,
                    size: 16,
                    color: AppColors.accent,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '오늘 추천',
                    style: AppTypography.title15.copyWith(
                      color: AppColors.foreground,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      cat['label']!.toString(),
                      style: AppTypography.body11.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '수면이 조금 들쑥날쑥해서, 오늘은 "배터리 충전"부터 도와줄게요.',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _stateChips.map((Map<String, Object> chip) {
                  final bool warning = chip['warning']! as bool;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: warning
                          ? const Color(0xFFFEF2F2)
                          : const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: warning
                            ? const Color(0xFFFCA5A5)
                            : const Color(0xFFFDE68A),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          chip['icon']! as IconData,
                          size: 12,
                          color: warning
                              ? const Color(0xFFEF4444)
                              : const Color(0xFFA16207),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          chip['label']! as String,
                          style: AppTypography.body12.copyWith(
                            color: warning
                                ? const Color(0xFFDC2626)
                                : const Color(0xFF92400E),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _showWhySheet(context),
                borderRadius: BorderRadius.circular(10),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        '왜 이 추천인가요?',
                        style: AppTypography.title15.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _categories.keys.map((String key) {
              final bool active = key == category;
              final Map<String, Object> info = _categories[key]!;
              return Padding(
                padding: EdgeInsets.only(right: key == 'sleep' ? 0 : 8),
                child: InkWell(
                  onTap: () => setState(() => category = key),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 72),
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.primary
                          : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: active
                            ? AppColors.primary
                            : const Color(0xFFD1D5DB),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          info['icon']! as IconData,
                          size: 14,
                          color: active
                              ? Colors.white
                              : AppColors.mutedForeground,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          info['label']! as String,
                          style: AppTypography.body13.copyWith(
                            color: active
                                ? Colors.white
                                : AppColors.mutedForeground,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (key == 'sleep' && !active) ...<Widget>[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '추천',
                              style: AppTypography.body10.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        ...queries.map((Map<String, String> query) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadii.r16),
                onTap: () => Navigator.pushNamed(
                  context,
                  '/daily/youtube-results?q=${Uri.encodeComponent(query['title']!)}',
                ),
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3F4F6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.search_rounded,
                        size: 16,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '"${query['title']!}"',
                            style: AppTypography.title16.copyWith(
                              color: AppColors.foreground,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            query['subtitle']!,
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () async {
                        final ScaffoldMessengerState messenger =
                            ScaffoldMessenger.of(context);
                        await Clipboard.setData(
                          ClipboardData(text: query['title']!),
                        );
                        if (!mounted) return;
                        messenger.showSnackBar(
                          const SnackBar(content: Text('검색어를 복사했어요.')),
                        );
                      },
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF3F4F6),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.content_copy_rounded,
                          size: 14,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        _CardSurface(
          child: InkWell(
            onTap: () => _showSettingsSheet(context),
            borderRadius: BorderRadius.circular(AppRadii.r16),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: AppColors.mutedForeground,
                ),
                const SizedBox(width: 8),
                Text(
                  '추천 옵션',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const Spacer(),
                Text(
                  '5~10분 · 가벼움',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: Color(0xFF9CA3AF),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: InkWell(
            onTap: () => Navigator.pushNamed(context, '/daily/query-templates'),
            borderRadius: BorderRadius.circular(AppRadii.r16),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.menu_book_outlined,
                  size: 18,
                  color: AppColors.mutedForeground,
                ),
                const SizedBox(width: 8),
                Text(
                  '다른 검색어 보기',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const Spacer(),
                Text(
                  '150개 템플릿',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: Color(0xFF9CA3AF),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          '이 추천은 의료 진단이 아니라, 생활 리듬을 돕기 위한 안내입니다.\n외부(YouTube)로 이동합니다.',
          textAlign: TextAlign.center,
          style: AppTypography.body12.copyWith(color: const Color(0xFF9CA3AF)),
        ),
      ],
    );
  }

  void _showWhySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '왜 이 추천인가요?',
                  style: AppTypography.h2.copyWith(color: AppColors.foreground),
                ),
                const SizedBox(height: 8),
                Text(
                  '수면·활동·피로·스트레스·리듬 상태를 함께 보고 오늘 카테고리를 선택합니다.',
                  style: AppTypography.body14.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('닫기'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSettingsSheet(BuildContext context) {
    String duration = '5~10분';
    String intensity = '가벼움';
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) => StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text('추천 옵션', style: AppTypography.h2),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: duration,
                    decoration: const InputDecoration(labelText: '길이'),
                    items: const <DropdownMenuItem<String>>[
                      DropdownMenuItem(value: '5~10분', child: Text('5~10분')),
                      DropdownMenuItem(value: '10~15분', child: Text('10~15분')),
                      DropdownMenuItem(value: '15~20분', child: Text('15~20분')),
                    ],
                    onChanged: (String? v) =>
                        setModalState(() => duration = v ?? '5~10분'),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: intensity,
                    decoration: const InputDecoration(labelText: '강도'),
                    items: const <DropdownMenuItem<String>>[
                      DropdownMenuItem(value: '가벼움', child: Text('가벼움')),
                      DropdownMenuItem(value: '보통', child: Text('보통')),
                    ],
                    onChanged: (String? v) =>
                        setModalState(() => intensity = v ?? '가벼움'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(this.context).showSnackBar(
                        SnackBar(
                          content: Text('옵션 적용: $duration · $intensity'),
                        ),
                      );
                    },
                    child: const Text('적용'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class YouTubeResultsReplacementScreen extends StatefulWidget {
  const YouTubeResultsReplacementScreen({
    super.key,
    required this.query,
    required this.forceError,
  });

  final String query;
  final bool forceError;

  @override
  State<YouTubeResultsReplacementScreen> createState() =>
      _YouTubeResultsReplacementScreenState();
}

class _YouTubeResultsReplacementScreenState
    extends State<YouTubeResultsReplacementScreen> {
  String filter = 'all';
  String state = 'loading';

  static const List<Map<String, Object>> videos = <Map<String, Object>>[
    <String, Object>{
      'title': '시니어 맞춤 10분 전신 스트레칭',
      'channel': '건강TV',
      'duration': '10:23',
      'tags': <String>['스트레칭', '가벼움'],
    },
    <String, Object>{
      'title': '5분 호흡 명상 가이드',
      'channel': '마음챙김',
      'duration': '5:45',
      'tags': <String>['명상', '짧게'],
    },
    <String, Object>{
      'title': '잠이 잘 오는 저녁 루틴',
      'channel': '수면케어',
      'duration': '8:12',
      'tags': <String>['수면', '가벼움'],
    },
    <String, Object>{
      'title': '의자에서 하는 전신 체조',
      'channel': '실버운동',
      'duration': '12:30',
      'tags': <String>['의자운동', '체조'],
    },
  ];

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => state = widget.forceError ? 'error' : 'results');
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> filtered = videos.where((
      Map<String, Object> v,
    ) {
      final List<String> tags = (v['tags']! as List<String>);
      if (filter == 'all') return true;
      if (filter == 'short') {
        return (v['duration'] as String).startsWith('5') ||
            (v['duration'] as String).startsWith('8');
      }
      if (filter == 'easy') return tags.contains('가벼움');
      if (filter == 'chair') return tags.contains('의자운동');
      if (filter == 'sleep') return tags.contains('수면');
      if (filter == 'meditation') return tags.contains('명상');
      return true;
    }).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '검색 결과',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            border: Border.all(
              color: const Color(0xFFFCA5A5).withValues(alpha: 0.2),
            ),
            borderRadius: BorderRadius.circular(AppRadii.r12),
          ),
          child: Text(
            '외부(YouTube)로 이동합니다.',
            style: AppTypography.body12.copyWith(
              color: const Color(0xFFDC2626),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Row(
            children: <Widget>[
              const Icon(Icons.search, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '"${widget.query}"',
                  style: AppTypography.body14.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ),
              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
                child: const Text('검색어 변경'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              const <Map<String, String>>[
                <String, String>{'key': 'all', 'label': '전체'},
                <String, String>{'key': 'short', 'label': '짧게'},
                <String, String>{'key': 'easy', 'label': '가벼움'},
                <String, String>{'key': 'chair', 'label': '의자운동'},
                <String, String>{'key': 'sleep', 'label': '수면'},
                <String, String>{'key': 'meditation', 'label': '명상'},
              ].map((Map<String, String> chip) {
                return ChoiceChip(
                  selected: chip['key'] == filter,
                  label: Text(chip['label']!),
                  onSelected: (_) => setState(() => filter = chip['key']!),
                );
              }).toList(),
        ),
        const SizedBox(height: 8),
        if (state == 'loading')
          ...List<Widget>.generate(4, (int i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _CardSurface(
                child: Row(
                  children: <Widget>[
                    Container(width: 90, height: 56, color: AppColors.muted),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(
                            height: 10,
                            child: ColoredBox(color: AppColors.muted),
                          ),
                          SizedBox(height: 6),
                          SizedBox(
                            height: 10,
                            width: 120,
                            child: ColoredBox(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        if (state == 'error')
          _CardSurface(
            child: Column(
              children: <Widget>[
                const Icon(
                  Icons.error_outline,
                  color: Color(0xFFDC2626),
                  size: 30,
                ),
                const SizedBox(height: 8),
                Text('추천을 불러오지 못했어요.', style: AppTypography.title16),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () => setState(() => state = 'loading'),
                      child: const Text('다시 시도'),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/youtube-query'),
                      child: const Text('다른 검색어'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (state == 'results' && filtered.isEmpty)
          _CardSurface(
            child: Column(
              children: <Widget>[
                const Icon(
                  Icons.video_camera_back_outlined,
                  color: AppColors.mutedForeground,
                  size: 30,
                ),
                const SizedBox(height: 8),
                Text('검색 결과가 없어요.', style: AppTypography.title16),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: () => setState(() => filter = 'all'),
                      child: const Text('필터 초기화'),
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/youtube-query'),
                      child: const Text('다른 검색어'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (state == 'results' && filtered.isNotEmpty)
          ...filtered.map((Map<String, Object> video) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _CardSurface(
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 90,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColors.muted,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            video['title']!.toString(),
                            style: AppTypography.body13.copyWith(
                              color: AppColors.foreground,
                            ),
                          ),
                          Text(
                            '${video['channel']} · ${video['duration']}',
                            style: AppTypography.body11.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                          Wrap(
                            spacing: 4,
                            children: (video['tags']! as List<String>)
                                .take(2)
                                .map((String tag) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.background,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      tag,
                                      style: AppTypography.body10.copyWith(
                                        color: AppColors.mutedForeground,
                                      ),
                                    ),
                                  );
                                })
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.open_in_new,
                      color: AppColors.mutedForeground,
                      size: 16,
                    ),
                  ],
                ),
              ),
            );
          }),
        if (state == 'results' && filtered.isNotEmpty)
          OutlinedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/daily/youtube-query'),
            child: const Text('다른 검색어로 보기'),
          ),
      ],
    );
  }
}

class QueryTemplateLibraryReplacementScreen extends StatefulWidget {
  const QueryTemplateLibraryReplacementScreen({super.key});

  @override
  State<QueryTemplateLibraryReplacementScreen> createState() =>
      _QueryTemplateLibraryReplacementScreenState();
}

class _QueryTemplateLibraryReplacementScreenState
    extends State<QueryTemplateLibraryReplacementScreen> {
  final TextEditingController _controller = TextEditingController();
  String category = 'all';
  String query = '';
  String? copiedId;

  static const Map<String, List<String>> templates = <String, List<String>>{
    'exercise': <String>[
      '시니어 전신 스트레칭 10분',
      '의자 스트레칭 5분',
      '실내 걷기 운동 20분',
      '가벼운 유산소 10분',
    ],
    'meditation': <String>[
      '5분 호흡 명상',
      '바디스캔 명상 10분',
      '걷기 명상 10분',
      '저녁 이완 명상 10분',
    ],
    'diet': <String>[
      '자연식 아침 간단 레시피',
      '따뜻한 죽 레시피',
      '속 편한 저녁 국 레시피',
      '일주일 식단 계획 세우기',
    ],
    'sleep': <String>[
      '잠들기 전 10분 수면 루틴',
      '수면 준비 호흡 5분',
      '취침 전 스트레칭 5분',
      '아침 햇빛 루틴 5분',
    ],
  };

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<String, List<String>>> sections = templates.entries
        .where((MapEntry<String, List<String>> e) {
          if (category != 'all' && e.key != category) return false;
          return true;
        })
        .map((MapEntry<String, List<String>> e) {
          final List<String> filtered = e.value
              .where(
                (String t) => t.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
          return MapEntry<String, List<String>>(e.key, filtered);
        })
        .where((MapEntry<String, List<String>> e) => e.value.isNotEmpty)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '검색어 템플릿',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            hintText: '검색어 검색',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (String v) => setState(() => query = v),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              const <Map<String, String>>[
                <String, String>{'key': 'all', 'label': '전체'},
                <String, String>{'key': 'exercise', 'label': '운동'},
                <String, String>{'key': 'meditation', 'label': '명상'},
                <String, String>{'key': 'diet', 'label': '식단'},
                <String, String>{'key': 'sleep', 'label': '수면루틴'},
              ].map((Map<String, String> chip) {
                return ChoiceChip(
                  label: Text(chip['label']!),
                  selected: category == chip['key'],
                  onSelected: (_) => setState(() => category = chip['key']!),
                );
              }).toList(),
        ),
        const SizedBox(height: 8),
        if (sections.isEmpty)
          _CardSurface(
            child: Center(
              child: Text(
                '일치하는 검색어가 없어요.',
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ),
          )
        else
          ...sections.map((MapEntry<String, List<String>> section) {
            final String sectionLabel = switch (section.key) {
              'exercise' => '운동',
              'meditation' => '명상',
              'diet' => '식단',
              _ => '수면루틴',
            };
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _CardSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(sectionLabel, style: AppTypography.title16),
                    const SizedBox(height: 4),
                    const Text('1. 진단/치료 표현 금지\n2. 부담 낮은 키워드 사용\n3. 5~20분 중심'),
                    const SizedBox(height: 8),
                    ...section.value.asMap().entries.map((
                      MapEntry<int, String> entry,
                    ) {
                      final int idx = entry.key + 1;
                      final String text = entry.value;
                      final String id = '${section.key}-$idx';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 24,
                              height: 24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '$idx',
                                style: AppTypography.body11.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(text, style: AppTypography.body13),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() => copiedId = id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('복사됨: $text')),
                                );
                              },
                              icon: Icon(
                                copiedId == id ? Icons.check : Icons.copy,
                                size: 16,
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.pushNamed(
                                context,
                                '/daily/youtube-results?q=${Uri.encodeComponent(text)}',
                              ),
                              icon: const Icon(Icons.play_arrow, size: 16),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          }),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/daily/youtube-query'),
          child: const Text('AI 추천 검색어로 돌아가기'),
        ),
      ],
    );
  }
}

class FoodIdeasReplacementScreen extends StatefulWidget {
  const FoodIdeasReplacementScreen({super.key});

  @override
  State<FoodIdeasReplacementScreen> createState() =>
      _FoodIdeasReplacementScreenState();
}

class _FoodIdeasReplacementScreenState
    extends State<FoodIdeasReplacementScreen> {
  int? copiedIndex;
  bool campInterest = false;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> meals = <Map<String, Object>>[
      <String, Object>{
        'type': '아침',
        'menus': <String>['따뜻한 오트밀 & 제철 과일', '견과류 토핑'],
        'point': '따뜻한 식사로 하루를 시작해요',
        'ingredients': <String>['오트밀', '바나나', '꿀', '견과류', '우유(두유)'],
        'youtube': true,
      },
      <String, Object>{
        'type': '점심',
        'menus': <String>['현미밥 & 된장찌개 정식', '계절 나물 반찬'],
        'point': '소화에 편안한 가벼운 한식이에요',
        'ingredients': <String>['현미', '두부', '된장', '계절 나물', '달걀'],
        'youtube': false,
      },
      <String, Object>{
        'type': '저녁',
        'menus': <String>['닭가슴살 샐러드', '고구마 한 개'],
        'point': '편안한 수면을 위한 가벼운 저녁이에요',
        'ingredients': <String>['닭가슴살', '고구마', '브로콜리', '올리브유', '레몬즙'],
        'youtube': true,
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '오늘의 식사 아이디어',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        Text(
          '캠프 연계 루틴 식단 아이디어예요.',
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        ...meals.asMap().entries.map((
          MapEntry<int, Map<String, Object>> entry,
        ) {
          final int idx = entry.key;
          final Map<String, Object> meal = entry.value;
          final bool copied = copiedIndex == idx;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(meal['type']!.toString(), style: AppTypography.title16),
                  const SizedBox(height: 4),
                  ...(meal['menus']! as List<String>).map(
                    (String m) => Text(m, style: AppTypography.body14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    meal['point']!.toString(),
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (meal['ingredients']! as List<String>).map((
                      String ingredient,
                    ) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          ingredient,
                          style: AppTypography.body11.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      if (meal['youtube'] == true)
                        OutlinedButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            '/daily/youtube-query',
                          ),
                          child: const Text('레시피 영상'),
                        ),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() => copiedIndex = idx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('장보기 메모를 복사했어요.')),
                          );
                        },
                        icon: Icon(copied ? Icons.check : Icons.copy, size: 16),
                        label: Text(copied ? '복사됨' : '장보기 메모'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('캠프 식단을 집에서도 이어가요'),
              const SizedBox(height: 6),
              Text(
                '캠프 식단을 참고해 집에서도 비슷한 루틴을 유지해 보세요.',
                style: AppTypography.body13,
              ),
              const SizedBox(height: 8),
              if (!campInterest)
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() => campInterest = true);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('관심 등록했어요.')));
                  },
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('관심 등록하기'),
                )
              else
                Row(
                  children: <Widget>[
                    const Icon(Icons.check_circle, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(
                      '관심 등록 완료',
                      style: AppTypography.body14.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class WeeklyInsightReplacementScreen extends StatefulWidget {
  const WeeklyInsightReplacementScreen({super.key});

  @override
  State<WeeklyInsightReplacementScreen> createState() =>
      _WeeklyInsightReplacementScreenState();
}

class _WeeklyInsightReplacementScreenState
    extends State<WeeklyInsightReplacementScreen> {
  String? selectedGoal;
  bool goalSaved = false;

  @override
  Widget build(BuildContext context) {
    const List<String> goals = <String>[
      '수면 규칙성 유지 (11시 전 취침)',
      '매일 산책 20분 이상',
      '호흡 명상 주 5회',
      '스트레칭 매일 아침',
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '주간 리듬 인사이트',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        Text(
          '2월 22일 ~ 2월 28일',
          style: AppTypography.body13.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const <Widget>[
              _SectionTitle('수면 규칙성'),
              SizedBox(height: 8),
              _ProgressRow(
                label: '평균 수면 6.7시간',
                score: 67,
                color: AppColors.primary,
              ),
              SizedBox(height: 8),
              _SectionTitle('활동량'),
              SizedBox(height: 8),
              _ProgressRow(
                label: '평균 4,757걸음',
                score: 54,
                color: Color(0xFF22C55E),
              ),
              SizedBox(height: 8),
              _SectionTitle('스트레스 추세'),
              SizedBox(height: 8),
              _ProgressRow(
                label: '평균 51점',
                score: 51,
                color: Color(0xFFF59E0B),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('이번 주 가장 도움이 된 것'),
              const SizedBox(height: 8),
              Text('1. 가벼운 산책 20분 (5회 완료)', style: AppTypography.body14),
              Text('2. 호흡 명상 10분 (4회 완료)', style: AppTypography.body13),
              Text('3. 아침 스트레칭 8분 (3회 완료)', style: AppTypography.body13),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('다음 주 한 가지 목표'),
              const SizedBox(height: 8),
              if (goalSaved)
                Row(
                  children: <Widget>[
                    const Icon(Icons.check_circle, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        selectedGoal ?? '-',
                        style: AppTypography.body14.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: goals.map((String goal) {
                    return ChoiceChip(
                      label: Text(goal),
                      selected: selectedGoal == goal,
                      onSelected: (_) => setState(() => selectedGoal = goal),
                    );
                  }).toList(),
                ),
              if (!goalSaved)
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('건너뛰기'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: selectedGoal == null
                            ? null
                            : () {
                                setState(() => goalSaved = true);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('다음 주 목표를 저장했어요.'),
                                  ),
                                );
                              },
                        child: const Text('목표 저장'),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/report'),
          child: const Text('리포트로 돌아가기'),
        ),
      ],
    );
  }
}

class _CampChecklistItem {
  const _CampChecklistItem({
    required this.id,
    required this.label,
    required this.description,
    required this.required,
    required this.icon,
    this.route,
    this.note,
    this.baselineValue,
  });

  final String id;
  final String label;
  final String description;
  final bool required;
  final IconData icon;
  final String? route;
  final String? note;
  final String? baselineValue;
}

const String _campBaselineStateKey = 'camp.baseline.items';
const String _campMeasurementStateKey = 'camp.measurement.items';
const String _campReportReadyKey = 'camp.report.ready';
const String _campReportDownloadedKey = 'camp.report.downloaded';
const String _campReportSharedKey = 'camp.report.shared';
const String _campReportPrivacyKey = 'camp.report.privacy';

const List<_CampChecklistItem> _baselineChecklist = <_CampChecklistItem>[
  _CampChecklistItem(
    id: 'watch',
    label: '워치 동기화',
    description: '수면·활동 데이터를 가져와요',
    required: true,
    icon: Icons.watch,
    note: '워치 없이도 마음 체크, 두뇌 놀이는 가능해요',
  ),
  _CampChecklistItem(
    id: 'mind',
    label: '마음 체크',
    description: '오늘 감정 상태를 기록해요',
    required: true,
    icon: Icons.favorite,
    route: '/check/mind',
  ),
  _CampChecklistItem(
    id: 'brain',
    label: '두뇌 놀이',
    description: '간단한 인지 게임으로 확인해요',
    required: false,
    icon: Icons.psychology_alt,
    route: '/check/brain',
  ),
  _CampChecklistItem(
    id: 'stress',
    label: '스트레스 측정',
    description: '현장 기기로 측정해요 (코디네이터 안내)',
    required: true,
    icon: Icons.monitor_heart,
    note: '코디네이터에게 QR을 보여주세요',
  ),
];

const List<_CampChecklistItem> _measurementChecklist = <_CampChecklistItem>[
  _CampChecklistItem(
    id: 'mind',
    label: '마음 체크 (재측정)',
    description: '지금 감정 상태를 다시 기록해요',
    required: true,
    icon: Icons.favorite,
    baselineValue: 'Day1: 5/10',
  ),
  _CampChecklistItem(
    id: 'brain',
    label: '두뇌 놀이 (재측정)',
    description: '간단한 인지 게임으로 다시 확인해요',
    required: true,
    icon: Icons.psychology_alt,
    baselineValue: 'Day1: 55점',
  ),
  _CampChecklistItem(
    id: 'stress',
    label: '스트레스 측정 (재측정)',
    description: '현장 기기로 재측정해요',
    required: true,
    icon: Icons.monitor_heart,
    baselineValue: 'Day1: 72점',
  ),
];

Map<String, bool> _readChecklistState(
  Object? raw,
  List<_CampChecklistItem> template,
) {
  final Map<String, bool> state = <String, bool>{
    for (final _CampChecklistItem item in template) item.id: false,
  };
  if (raw is Map) {
    for (final MapEntry<dynamic, dynamic> entry in raw.entries) {
      if (entry.key is String &&
          entry.value is bool &&
          state.containsKey(entry.key)) {
        state[entry.key as String] = entry.value as bool;
      }
    }
  }
  return state;
}

void _writeChecklistState(
  AppState appState,
  String key,
  Map<String, bool> state,
) {
  appState.writeMemory(key, Map<String, bool>.from(state));
}

class CampReplacementScreen extends StatefulWidget {
  const CampReplacementScreen({super.key});

  @override
  State<CampReplacementScreen> createState() => _CampReplacementScreenState();
}

class _CampReplacementScreenState extends State<CampReplacementScreen> {
  String topSegment = '내 캠프';
  String activeSegment = '일정';
  String activeFilter = '전체';

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final Map<String, bool> baselineState = _readChecklistState(
      appState.readMemory(_campBaselineStateKey),
      _baselineChecklist,
    );
    final Map<String, bool> measurementState = _readChecklistState(
      appState.readMemory(_campMeasurementStateKey),
      _measurementChecklist,
    );
    final int requiredBaselineCount = _baselineChecklist
        .where((item) => item.required)
        .length;
    final int requiredBaselineDone = _baselineChecklist
        .where((item) => item.required && (baselineState[item.id] ?? false))
        .length;
    final bool baselineReady = requiredBaselineDone >= requiredBaselineCount;
    final bool measurementReady = _measurementChecklist.every(
      (item) => measurementState[item.id] ?? false,
    );
    final bool reportReady = appState.readMemory(_campReportReadyKey) == true;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '캠프',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          selected: <String>{topSegment},
          showSelectedIcon: false,
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(value: '캠프 탐색', label: Text('캠프 탐색')),
            ButtonSegment<String>(value: '내 캠프', label: Text('내 캠프')),
          ],
          onSelectionChanged: (Set<String> values) =>
              setState(() => topSegment = values.first),
        ),
        const SizedBox(height: 8),
        if (topSegment == '캠프 탐색') ...<Widget>[
          TextField(
            decoration: const InputDecoration(
              hintText: '지역/테마로 검색',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                const <String>[
                  '전체',
                  '2~3일',
                  '3~4일',
                  '7일',
                  '리듬 리셋',
                  '스트레스 회복',
                  '두뇌·마음',
                ].map((String chip) {
                  return ChoiceChip(
                    label: Text(chip),
                    selected: chip == activeFilter,
                    onSelected: (_) => setState(() => activeFilter = chip),
                  );
                }).toList(),
          ),
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const <Widget>[
                _SectionTitle('추천 캠프'),
                SizedBox(height: 8),
                Text('리듬 리셋 2박3일 캠프'),
                Text('강원 평창 치유마을 · 398,000원'),
                SizedBox(height: 8),
                Text('스트레스 회복 3박4일 캠프'),
                Text('전남 장성 편백숲 마을 · 548,000원'),
                SizedBox(height: 8),
                Text('두뇌·마음 집중 7일 캠프'),
                Text('충남 태안 해변 치유마을 · 980,000원'),
              ],
            ),
          ),
        ] else ...<Widget>[
          if (reportReady)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(AppRadii.r14),
              ),
              padding: const EdgeInsets.all(12),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.check_circle, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '최종 리포트가 준비되었어요. 저장/공유를 진행할 수 있어요.',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF0E4B2E),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          SegmentedButton<String>(
            selected: <String>{activeSegment},
            showSelectedIcon: false,
            segments: const <ButtonSegment<String>>[
              ButtonSegment<String>(value: '일정', label: Text('일정')),
              ButtonSegment<String>(value: '프로그램', label: Text('프로그램')),
              ButtonSegment<String>(value: '식단', label: Text('식단')),
              ButtonSegment<String>(value: '산책', label: Text('산책')),
            ],
            onSelectionChanged: (Set<String> values) =>
                setState(() => activeSegment = values.first),
          ),
          const SizedBox(height: 8),
          if (activeSegment == '일정')
            _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _SectionTitle('Day 타임라인'),
                  const SizedBox(height: 8),
                  _timelineTile(
                    context: context,
                    day: 1,
                    label: '기준선 측정',
                    goal: '나의 시작점을 확인해요',
                    badgeLabel: baselineReady ? '완료' : '기준선',
                    badgeColor: baselineReady
                        ? const Color(0xFFDCFCE7)
                        : const Color(0xFFFFF1E8),
                    badgeTextColor: baselineReady
                        ? const Color(0xFF15803D)
                        : AppColors.accent,
                    route: '/camp/baseline',
                  ),
                  _timelineTile(
                    context: context,
                    day: 2,
                    label: '체험 & 기록',
                    goal: '프로그램에 참여하고 기록해요',
                    badgeLabel: '일일체크',
                    badgeColor: const Color(0xFFEEF2FF),
                    badgeTextColor: const Color(0xFF3730A3),
                  ),
                  _timelineTile(
                    context: context,
                    day: 3,
                    label: '중간 점검',
                    goal: '변화가 시작되었는지 확인해요',
                    badgeLabel: measurementReady ? '완료' : '재측정',
                    badgeColor: measurementReady
                        ? const Color(0xFFDCFCE7)
                        : const Color(0xFFFFF1E8),
                    badgeTextColor: measurementReady
                        ? const Color(0xFF15803D)
                        : AppColors.accent,
                    route: '/camp/measurement-gate',
                  ),
                  _timelineTile(
                    context: context,
                    day: 4,
                    label: '마무리 & 리포트',
                    goal: '변화를 정리하고 다음을 안내해요',
                    badgeLabel: reportReady ? '리포트완료' : '최종리포트',
                    badgeColor: reportReady
                        ? const Color(0xFFDCFCE7)
                        : const Color(0xFFFFF1E8),
                    badgeTextColor: reportReady
                        ? const Color(0xFF15803D)
                        : AppColors.accent,
                    route: reportReady
                        ? '/camp/report-export'
                        : '/camp/measurement-gate',
                  ),
                ],
              ),
            ),
          if (activeSegment == '프로그램')
            _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  _SectionTitle('프로그램'),
                  SizedBox(height: 8),
                  Text('09:00 아침 명상 & 호흡'),
                  Text('10:30 숲길 걷기 프로그램'),
                  Text('14:00 공동체 미술 활동'),
                  Text('16:00 스트레칭 & 체조'),
                ],
              ),
            ),
          if (activeSegment == '식단')
            _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  _SectionTitle('식단'),
                  SizedBox(height: 8),
                  Text('아침: 현미잡곡밥, 된장국, 나물 3종'),
                  Text('점심: 보리밥, 청국장, 두부조림'),
                  Text('저녁: 흑미밥, 닭볶음탕, 부추전'),
                ],
              ),
            ),
          if (activeSegment == '산책')
            _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  _SectionTitle('산책 코스'),
                  SizedBox(height: 8),
                  Text('가벼운 숲길 · 20분 · 1.2km'),
                  Text('호수 둘레길 · 40분 · 2.5km'),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _timelineTile({
    required BuildContext context,
    required int day,
    required String label,
    required String goal,
    required String badgeLabel,
    required Color badgeColor,
    required Color badgeTextColor,
    String? route,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: route == null ? null : () => Navigator.pushNamed(context, route),
      leading: CircleAvatar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.foreground,
        child: Text('$day'),
      ),
      title: Text(
        'Day $day · $label',
        style: AppTypography.body14.copyWith(color: AppColors.foreground),
      ),
      subtitle: Text(
        goal,
        style: AppTypography.body12.copyWith(color: AppColors.mutedForeground),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              badgeLabel,
              style: AppTypography.body11.copyWith(
                color: badgeTextColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (route != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class BaselineChecklistReplacementScreen extends StatefulWidget {
  const BaselineChecklistReplacementScreen({super.key});

  @override
  State<BaselineChecklistReplacementScreen> createState() =>
      _BaselineChecklistReplacementScreenState();
}

class _BaselineChecklistReplacementScreenState
    extends State<BaselineChecklistReplacementScreen> {
  bool _loaded = false;
  late Map<String, bool> _state;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    _state = _readChecklistState(
      appState.readMemory(_campBaselineStateKey),
      _baselineChecklist,
    );
  }

  int get _doneCount => _state.values.where((bool done) => done).length;
  int get _requiredCount =>
      _baselineChecklist.where((item) => item.required).length;
  int get _requiredDone => _baselineChecklist
      .where((item) => item.required && (_state[item.id] ?? false))
      .length;
  bool get _canProceed => _requiredDone >= _requiredCount;

  bool _isLocked(int index) {
    if (index == 0) return false;
    final _CampChecklistItem prev = _baselineChecklist[index - 1];
    if (!prev.required) return false;
    return !(_state[prev.id] ?? false);
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    _writeChecklistState(appState, _campBaselineStateKey, _state);
  }

  void _markDone(String id) {
    setState(() => _state[id] = true);
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/camp'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '기준선 체크',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppRadii.r12),
          ),
          child: Text(
            '이건 진단이 아니라 기준선 확인이에요. 캠프 전후 변화를 비교하기 위한 시작점을 기록합니다.',
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF0E4B2E),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('진행률', style: AppTypography.body13),
                  const Spacer(),
                  Text(
                    '$_doneCount/${_baselineChecklist.length} 완료',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: _doneCount / _baselineChecklist.length,
                borderRadius: BorderRadius.circular(999),
                backgroundColor: AppColors.muted,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _canProceed
                    ? '필수 항목을 모두 완료했어요! 캠프를 시작할 수 있어요.'
                    : '필수 항목 $_requiredDone/$_requiredCount개 완료. 필수 항목을 먼저 마쳐주세요.',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._baselineChecklist.asMap().entries.map((entry) {
          final int index = entry.key;
          final _CampChecklistItem item = entry.value;
          final bool done = _state[item.id] ?? false;
          final bool locked = _isLocked(index);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: done
                            ? const Color(0xFF22C55E)
                            : AppColors.secondary,
                        foregroundColor: done
                            ? Colors.white
                            : AppColors.primary,
                        child: Icon(done ? Icons.check : item.icon, size: 18),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Wrap(
                              spacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Text(item.label, style: AppTypography.title15),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.required
                                        ? const Color(0xFFFEF2F2)
                                        : AppColors.background,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    item.required ? '필수' : '선택',
                                    style: AppTypography.body11.copyWith(
                                      color: item.required
                                          ? const Color(0xFFDC2626)
                                          : AppColors.mutedForeground,
                                    ),
                                  ),
                                ),
                                if (done)
                                  Text(
                                    '완료',
                                    style: AppTypography.body11.copyWith(
                                      color: const Color(0xFF15803D),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.description,
                              style: AppTypography.body12.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                            if (item.note != null)
                              Text(
                                item.note!,
                                style: AppTypography.body11.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (!done) ...<Widget>[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        if (item.route != null)
                          OutlinedButton(
                            onPressed: locked
                                ? null
                                : () =>
                                      Navigator.pushNamed(context, item.route!),
                            child: Text(locked ? '이전 단계 필요' : '해당 체크로 이동'),
                          ),
                        ElevatedButton(
                          onPressed: locked ? null : () => _markDone(item.id),
                          child: Text(item.route == null ? '지금 측정하기' : '완료 처리'),
                        ),
                        if (!item.required)
                          TextButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('선택 항목은 건너뛸 수 있어요.'),
                                ),
                              );
                            },
                            child: const Text('건너뛰기'),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
        ElevatedButton(
          onPressed: !_canProceed
              ? null
              : () {
                  _persist();
                  final AppState appState = AppStateScope.of(context);
                  appState.writeMemory(_campReportReadyKey, false);
                  Navigator.pushNamed(context, '/camp');
                },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: Text(_canProceed ? '캠프 시작하기' : '필수 항목을 먼저 완료해 주세요'),
        ),
      ],
    );
  }
}

class MeasurementGateReplacementScreen extends StatefulWidget {
  const MeasurementGateReplacementScreen({super.key});

  @override
  State<MeasurementGateReplacementScreen> createState() =>
      _MeasurementGateReplacementScreenState();
}

class _MeasurementGateReplacementScreenState
    extends State<MeasurementGateReplacementScreen> {
  bool _loaded = false;
  late Map<String, bool> _state;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    _state = _readChecklistState(
      appState.readMemory(_campMeasurementStateKey),
      _measurementChecklist,
    );
  }

  int get _doneCount => _state.values.where((bool done) => done).length;
  bool get _allDone =>
      _measurementChecklist.every((item) => _state[item.id] ?? false);

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    _writeChecklistState(appState, _campMeasurementStateKey, _state);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/camp'),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '마지막 날 재측정',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '최종 리포트를 만들기 위해 3가지 재측정이 필요해요',
                style: AppTypography.title15,
              ),
              const SizedBox(height: 4),
              Text(
                'Day1 기준선과 비교해서 캠프 기간 동안의 변화를 보여드릴게요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: _doneCount / _measurementChecklist.length,
                borderRadius: BorderRadius.circular(999),
                backgroundColor: AppColors.muted,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '재측정 진행 $_doneCount/${_measurementChecklist.length}',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._measurementChecklist.map((item) {
          final bool done = _state[item.id] ?? false;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: done
                            ? const Color(0xFF22C55E)
                            : AppColors.secondary,
                        foregroundColor: done
                            ? Colors.white
                            : AppColors.primary,
                        child: Icon(done ? Icons.check : item.icon, size: 18),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(item.label, style: AppTypography.title15),
                            Text(
                              item.description,
                              style: AppTypography.body12.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (item.baselineValue != null) ...<Widget>[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppRadii.r10),
                      ),
                      child: Text(
                        '기준선 ${item.baselineValue}',
                        style: AppTypography.body11.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ),
                  ],
                  if (!done) ...<Widget>[
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        setState(() => _state[item.id] = true);
                        _persist();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item.label} 완료')),
                        );
                      },
                      child: const Text('지금 측정하기'),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
        ElevatedButton(
          onPressed: !_allDone
              ? null
              : () {
                  _persist();
                  final AppState appState = AppStateScope.of(context);
                  appState.writeMemory(_campReportReadyKey, false);
                  Navigator.pushNamed(context, '/camp/report-loading');
                },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: Text(_allDone ? '리포트 생성하기' : '모든 재측정을 완료해 주세요'),
        ),
      ],
    );
  }
}

class ReportLoadingReplacementScreen extends StatefulWidget {
  const ReportLoadingReplacementScreen({super.key});

  @override
  State<ReportLoadingReplacementScreen> createState() =>
      _ReportLoadingReplacementScreenState();
}

class _ReportLoadingReplacementScreenState
    extends State<ReportLoadingReplacementScreen> {
  static const List<String> steps = <String>[
    '수면·활동 데이터 정리 중',
    '마음 체크 변화 분석 중',
    '두뇌 놀이 결과 비교 중',
    '스트레스 전후 비교 중',
    '리포트 작성 중',
  ];
  int _currentStep = 0;
  bool _done = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 1200), (Timer timer) {
      if (_currentStep >= steps.length - 1) {
        timer.cancel();
        setState(() => _done = true);
        Future<void>.delayed(const Duration(milliseconds: 1500), () {
          if (!mounted) return;
          final AppState appState = AppStateScope.of(context);
          appState.writeMemory(_campReportReadyKey, true);
          Navigator.pushReplacementNamed(context, '/camp/report-export');
        });
      } else {
        setState(() => _currentStep += 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _CardSurface(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(
                width: 64,
                height: 64,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  value: _done ? 1 : null,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(_done ? '리포트 완성!' : '리포트 생성 중이에요', style: AppTypography.h2),
              const SizedBox(height: 4),
              Text(
                _done ? '곧 리포트 저장 화면으로 이동합니다.' : '캠프 기간 데이터를 정리하고 있어요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              ...steps.asMap().entries.map((MapEntry<int, String> entry) {
                final int index = entry.key;
                final bool active = index <= _currentStep;
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    active ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: active
                        ? AppColors.primary
                        : AppColors.mutedForeground,
                  ),
                  title: Text(
                    entry.value,
                    style: AppTypography.body13.copyWith(
                      color: active
                          ? AppColors.foreground
                          : AppColors.mutedForeground,
                    ),
                  ),
                );
              }),
              const SizedBox(height: 4),
              Text(
                '인터넷이 약해도 저장되며, 연결되면 완료돼요.',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReportExportReplacementScreen extends StatefulWidget {
  const ReportExportReplacementScreen({super.key});

  @override
  State<ReportExportReplacementScreen> createState() =>
      _ReportExportReplacementScreenState();
}

class _ReportExportReplacementScreenState
    extends State<ReportExportReplacementScreen> {
  bool _loaded = false;
  bool showShareModal = false;
  bool downloaded = false;
  bool shared = false;
  Map<String, bool> privacy = <String, bool>{
    '스트레스 점수': true,
    '마음 체크 결과': true,
    '두뇌 놀이 점수': false,
    '수면 상세': true,
    '연계 기관 안내': false,
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    downloaded = appState.readMemory(_campReportDownloadedKey) == true;
    shared = appState.readMemory(_campReportSharedKey) == true;
    final Object? savedPrivacy = appState.readMemory(_campReportPrivacyKey);
    if (savedPrivacy is Map) {
      for (final MapEntry<dynamic, dynamic> entry in savedPrivacy.entries) {
        if (entry.key is String &&
            entry.value is bool &&
            privacy.containsKey(entry.key)) {
          privacy[entry.key as String] = entry.value as bool;
        }
      }
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_campReportDownloadedKey, downloaded);
    appState.writeMemory(_campReportSharedKey, shared);
    appState.writeMemory(
      _campReportPrivacyKey,
      Map<String, bool>.from(privacy),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '리포트 저장 · 공유',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.description_outlined,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text('최종 리포트', style: AppTypography.title16),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(AppRadii.r12),
                ),
                padding: const EdgeInsets.all(10),
                child: Text(
                  '이 리포트는 의료 진단이 아니라, 캠프 기간 동안의 생활 지표 변화와 권장 루틴을 안내합니다.',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFFEA580C),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const <String>[
                  '수면 5.8 -> 6.9h',
                  '스트레스 72 -> 58',
                  '활동 3,200 -> 5,400',
                  '마음 에너지 4 -> 7/10',
                ].map((String metric) => _MetricChip(label: metric)).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: downloaded
              ? null
              : () {
                  setState(() => downloaded = true);
                  _persist();
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('PDF가 저장되었어요.')));
                },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.download),
          label: Text(downloaded ? 'PDF 저장 완료' : 'PDF로 저장하기'),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: shared
              ? null
              : () => setState(() => showShareModal = true),
          icon: const Icon(Icons.share),
          label: Text(shared ? '보호자 공유 완료' : '보호자에게 공유하기'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/report'),
          child: const Text('리포트 상세 보기'),
        ),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/'),
          child: const Text('홈으로 돌아가기'),
        ),
        if (showShareModal)
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(Icons.lock, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text('공유 범위 설정', style: AppTypography.title16),
                    const Spacer(),
                    IconButton(
                      onPressed: () => setState(() => showShareModal = false),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                Text(
                  '보호자에게 공유할 정보를 선택해 주세요.',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 8),
                ...privacy.keys.map((String key) {
                  return SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(key, style: AppTypography.body13),
                    value: privacy[key]!,
                    onChanged: (bool value) {
                      setState(() => privacy[key] = value);
                      _persist();
                    },
                  );
                }),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => showShareModal = false),
                        child: const Text('취소'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            shared = true;
                            showShareModal = false;
                          });
                          _persist();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('보호자에게 공유했어요.')),
                          );
                        },
                        child: const Text('공유하기'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ReportReplacementScreen extends StatefulWidget {
  const ReportReplacementScreen({super.key});

  @override
  State<ReportReplacementScreen> createState() =>
      _ReportReplacementScreenState();
}

class _ReportReplacementScreenState extends State<ReportReplacementScreen> {
  bool _loaded = false;
  String _topSegment = 'camp';
  String _view = 'home';

  static const List<Map<String, Object>> _compareData = <Map<String, Object>>[
    <String, Object>{
      'label': '수면',
      'before': '5.8시간',
      'after': '6.9시간',
      'improved': true,
    },
    <String, Object>{
      'label': '스트레스',
      'before': '72점',
      'after': '58점',
      'improved': true,
    },
    <String, Object>{
      'label': '활동',
      'before': '3200걸음',
      'after': '5400걸음',
      'improved': true,
    },
    <String, Object>{
      'label': '마음 에너지',
      'before': '4/10',
      'after': '7/10',
      'improved': true,
    },
    <String, Object>{
      'label': '두뇌 컨디션',
      'before': '55/100',
      'after': '68/100',
      'improved': true,
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? savedSegment = appState.readMemory(_reportTopSegmentKey);
    final Object? savedView = appState.readMemory(_reportViewKey);
    if (savedSegment is String) {
      _topSegment = savedSegment;
    }
    if (savedView is String) {
      _view = savedView;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_reportTopSegmentKey, _topSegment);
    appState.writeMemory(_reportViewKey, _view);
  }

  void _setView(String view) {
    setState(() => _view = view);
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    if (_view == 'final') {
      return _buildFinalReportView(context);
    }
    if (_view == 'referral') {
      return _buildReferralView(context);
    }
    return _buildHomeView(context);
  }

  Widget _buildHomeView(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '리포트',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 4),
        Text(
          '이 리포트는 의료 진단이 아니라, 생활 지표 변화와 권장 루틴을 안내합니다.',
          style: AppTypography.body11.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          selected: <String>{_topSegment},
          showSelectedIcon: false,
          segments: const <ButtonSegment<String>>[
            ButtonSegment<String>(value: 'camp', label: Text('캠프 리포트')),
            ButtonSegment<String>(value: 'weekly', label: Text('주간 리듬')),
            ButtonSegment<String>(value: 'monthly', label: Text('월간 리듬')),
          ],
          onSelectionChanged: (Set<String> values) {
            setState(() => _topSegment = values.first);
            _persist();
          },
        ),
        const SizedBox(height: 8),
        if (_topSegment == 'camp')
          Column(
            children: <Widget>[
              _CardSurface(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.description_outlined,
                    color: AppColors.accent,
                  ),
                  title: const Text('중간 리포트'),
                  subtitle: const Text('Day 2까지의 변화 요약'),
                  trailing: const _StatusPill(
                    label: '작성 중',
                    color: Color(0xFFF59E0B),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _CardSurface(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => _setView('final'),
                  leading: const Icon(
                    Icons.trending_up,
                    color: AppColors.primary,
                  ),
                  title: const Text('최종 리포트'),
                  subtitle: const Text('3박 4일 전후 비교와 다음 추천 루틴'),
                  trailing: const _StatusPill(
                    label: '완성됨',
                    color: Color(0xFF22C55E),
                  ),
                ),
              ),
            ],
          ),
        if (_topSegment == 'weekly')
          Column(
            children: <Widget>[
              _CardSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const <Widget>[
                    _SectionTitle('이번 주 리듬 요약'),
                    SizedBox(height: 4),
                    Text('2월 22일 ~ 2월 28일'),
                    SizedBox(height: 8),
                    _ProgressRow(
                      label: '수면 규칙성',
                      score: 67,
                      color: AppColors.primary,
                    ),
                    _ProgressRow(
                      label: '활동량',
                      score: 54,
                      color: Color(0xFF22C55E),
                    ),
                    _ProgressRow(
                      label: '스트레스',
                      score: 45,
                      color: Color(0xFFF59E0B),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _CardSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _SectionTitle('가장 도움이 된 활동'),
                    const SizedBox(height: 8),
                    Text('1. 가벼운 산책 20분', style: AppTypography.body14),
                    Text('2. 호흡 명상 10분', style: AppTypography.body13),
                    Text('3. 아침 스트레칭 8분', style: AppTypography.body13),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/daily/weekly-insight'),
                child: const Text('주간 인사이트 자세히 보기'),
              ),
            ],
          ),
        if (_topSegment == 'monthly')
          Column(
            children: <Widget>[
              _CardSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const <Widget>[
                    _SectionTitle('2월 리듬 요약'),
                    SizedBox(height: 4),
                    Text('월간 추세'),
                    SizedBox(height: 8),
                    _ProgressRow(
                      label: '1주차',
                      score: 55,
                      color: AppColors.primary,
                    ),
                    _ProgressRow(
                      label: '2주차',
                      score: 62,
                      color: AppColors.primary,
                    ),
                    _ProgressRow(
                      label: '3주차',
                      score: 58,
                      color: AppColors.primary,
                    ),
                    _ProgressRow(
                      label: '4주차',
                      score: 68,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              _CardSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _SectionTitle('좋아진 점'),
                    const SizedBox(height: 8),
                    ...const <String>[
                      '✔ 수면 규칙성이 향상되었어요',
                      '✔ 주간 활동량이 꾸준히 유지되고 있어요',
                      '✔ 스트레스 지수가 전반적으로 낮아졌어요',
                    ].map(
                      (String text) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(text, style: AppTypography.body13),
                      ),
                    ),
                    const SizedBox(height: 4),
                    _SectionTitle('유지할 점'),
                    const SizedBox(height: 8),
                    ...const <String>[
                      '· 아침 산책 습관을 이어가 보세요',
                      '· 저녁 명상을 꾸준히 하면 도움이 될 수 있어요',
                    ].map(
                      (String text) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(text, style: AppTypography.body13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => Navigator.pushNamed(context, '/referral/categories'),
          child: const Text('연계 기관 안내'),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('캠프 다음 단계', style: AppTypography.title15),
              const SizedBox(height: 4),
              Text(
                '캠프 예약/준비를 이어가면 리포트 해석이 더 쉬워져요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/camp'),
                child: const Text('캠프 진행 현황 보기'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFinalReportView(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '최종 리포트',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFFF1E8),
            borderRadius: BorderRadius.circular(AppRadii.r12),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '이 리포트는 의료 진단이 아니라, 캠프 기간 동안의 생활 지표 변화와 권장 루틴을 안내합니다.',
            style: AppTypography.body12.copyWith(
              color: const Color(0xFFEA580C),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('총평', style: AppTypography.title16),
              const SizedBox(height: 6),
              Text(
                '3박 4일 캠프 동안 수면과 활동 지표가 개선되었고, 스트레스가 감소했습니다. 현재 루틴을 2주 더 유지하면 변화가 안정화될 수 있어요.',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._compareData.map((Map<String, Object> item) {
          final bool improved = item['improved']! as bool;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          item['label']! as String,
                          style: AppTypography.title15,
                        ),
                      ),
                      Icon(
                        improved ? Icons.north_east : Icons.south_east,
                        size: 16,
                        color: improved
                            ? const Color(0xFF22C55E)
                            : const Color(0xFFF97316),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '개선',
                        style: AppTypography.body12.copyWith(
                          color: improved
                              ? const Color(0xFF22C55E)
                              : const Color(0xFFF97316),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: <Widget>[
                      Text(
                        '전: ${item['before']}',
                        style: AppTypography.body12.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('후: ${item['after']}', style: AppTypography.body14),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Text('현재 분기'),
                  SizedBox(width: 6),
                  _StatusPill(label: '주의', color: Color(0xFFF59E0B)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '지금은 생활 루틴을 조금 더 다듬어보면 좋아요.',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('다음 2주 추천 루틴', style: AppTypography.title15),
              const SizedBox(height: 8),
              ...const <Map<String, String>>[
                <String, String>{'time': '아침', 'activity': '10분 스트레칭 + 산책'},
                <String, String>{'time': '낮', 'activity': '두뇌 놀이 5분 + 공동체 활동'},
                <String, String>{'time': '저녁', 'activity': '명상 10분 + 감사일기'},
              ].map((Map<String, String> row) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 36,
                        child: Text(
                          row['time']!,
                          style: AppTypography.body13.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          row['activity']!,
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF374151),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () => ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('PDF 저장을 시작합니다.'))),
          icon: const Icon(Icons.download, size: 16),
          label: const Text('PDF로 저장'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('보호자 공유를 준비합니다.'))),
          icon: const Icon(Icons.share_outlined, size: 16),
          label: const Text('보호자에게 공유'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => _setView('referral'),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            backgroundColor: const Color(0xFFFFF1E8),
            foregroundColor: AppColors.accent,
            elevation: 0,
          ),
          child: const Text('연계 기관 안내'),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => _setView('home'),
          child: Text(
            '목록으로',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReferralView(BuildContext context) {
    final List<Map<String, Object>> centers = <Map<String, Object>>[
      <String, Object>{
        'name': '보건소 · 정신건강복지센터',
        'why': '마음 건강 상담, 스트레스 관리 프로그램 연계',
        'phone': '1577-0199',
        'prep': <String>['신분증', '건강보험증'],
      },
      <String, Object>{
        'name': '치매안심센터',
        'why': '두뇌 컨디션이 지속 하락할 경우 정밀 선별(CIST) 안내',
        'phone': '1899-9988',
        'prep': <String>['신분증', '보호자 연락처'],
      },
      <String, Object>{
        'name': '상담기관',
        'why': '정서 건강 전문 상담이 필요할 경우 연결',
        'phone': '109',
        'prep': <String>['별도 준비물 없음'],
      },
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '연계 기관 안내',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5EE),
            borderRadius: BorderRadius.circular(AppRadii.r16),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '필요 시 가까운 공공기관/상담기관으로 연결을 도와드립니다.',
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF0E4B2E),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...centers.map((Map<String, Object> center) {
          final List<String> prep = (center['prep']! as List<Object>)
              .cast<String>();
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.apartment,
                        color: AppColors.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          center['name']! as String,
                          style: AppTypography.title16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    center['why']! as String,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '준비물',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: prep
                        .map(
                          (String item) => Container(
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Text(
                              item,
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFF374151),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '${center['name']} 연결',
                      phone: center['phone']! as String,
                      variant: _CallVariant.referral,
                    ),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      backgroundColor: const Color(0xFFE8F5EE),
                      foregroundColor: AppColors.primary,
                      elevation: 0,
                    ),
                    child: Text('전화하기 ${center['phone']}'),
                  ),
                ],
              ),
            ),
          );
        }),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '긴급 도움',
                style: AppTypography.title15.copyWith(
                  color: const Color(0xFF991B1B),
                ),
              ),
              const SizedBox(height: 8),
              ...const <String>[
                '자살예방상담 109',
                '정신건강상담 1577-0199',
                '치매상담콜 1899-9988',
              ].map(
                (String text) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    text,
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => _setView('home'),
          child: const Text('리포트로 돌아가기'),
        ),
      ],
    );
  }
}

const String _moreNotificationMapKey = 'more.notifications';
const String _helpFaqCategoryKey = 'help.faq.category';
const String _helpFaqOpenIndexKey = 'help.faq.openIndex';
const String _referralPrevisitCheckedKey = 'referral.previsit.checked';
const String _referralFollowupAnswerKey = 'referral.followup.answer';
const String _reportTopSegmentKey = 'report.topSegment';
const String _reportViewKey = 'report.view';
const String _coordinatorActiveTabKey = 'coordinator.activeTab';
const String _coordinatorStressMeasuredKey = 'coordinator.stress.measured';
const String _coordinatorAttendanceKey = 'coordinator.attendance';
const String _coordinatorPlayStartedKey = 'coordinator.play.started';
const String _coordinatorChecklistParticipantsKey =
    'coordinator.reportChecklist.participants';
const String _coordinatorChecklistExpandedKey =
    'coordinator.reportChecklist.expandedId';
const String _coordinatorNoticeCategoryKey = 'coordinator.notice.category';
const String _coordinatorNoticeQueryKey = 'coordinator.notice.query';
const String _libraryDetailSectionKey = 'library.detail.section';
const String _libraryCopySectionKey = 'library.copy.section';
const String _libraryStatesSectionKey = 'library.states.section';
const String _libraryScenarioFilterKey = 'library.ai.scenario.filter';

enum _CallVariant { emergency, referral }

Future<void> _showCallConfirmDialog(
  BuildContext context, {
  required String title,
  required String phone,
  required _CallVariant variant,
}) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: Text(
          variant == _CallVariant.emergency
              ? '$phone 으로 바로 연결할까요? 도움이 필요하면 즉시 연락하세요.'
              : '$phone 으로 연결할까요?',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('나중에'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('$phone 연결을 준비합니다.')));
            },
            child: const Text('전화 연결'),
          ),
        ],
      );
    },
  );
}

class MoreReplacementScreen extends StatefulWidget {
  const MoreReplacementScreen({super.key});

  @override
  State<MoreReplacementScreen> createState() => _MoreReplacementScreenState();
}

class _MoreReplacementScreenState extends State<MoreReplacementScreen> {
  bool _loaded = false;
  bool _showMode = false;
  bool _showAccessibility = false;
  bool _showNotify = false;
  final Map<String, bool> _notifications = <String, bool>{
    'bedtime': true,
    'walk': false,
    'evening': true,
    'weekly': true,
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? rawNoti = appState.readMemory(_moreNotificationMapKey);
    if (rawNoti is Map) {
      for (final MapEntry<dynamic, dynamic> entry in rawNoti.entries) {
        if (entry.key is String &&
            entry.value is bool &&
            _notifications.containsKey(entry.key)) {
          _notifications[entry.key as String] = entry.value as bool;
        }
      }
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(
      _moreNotificationMapKey,
      Map<String, bool>.from(_notifications),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final String modeLabel = switch (appState.mode) {
      UserMode.participant => '참가자',
      UserMode.guardian => '보호자',
      UserMode.coordinator => '코디네이터',
      UserMode.admin => '관리자',
      UserMode.elder => '어르신 모드',
    };
    final String modeDesc = switch (appState.mode) {
      UserMode.participant => '기록 · 추천 · 리포트 · 캠프 예약',
      UserMode.guardian => '오늘 요약 · 리포트 확인 (읽기 전용)',
      UserMode.coordinator => '기기 입력 · 출석 · 놀이체크 진행',
      UserMode.admin => '프로그램 · 식단 · 숙소 · 운영 총괄',
      UserMode.elder => '큰 글씨 · 간편 체크 · 쉬운 리포트',
    };
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '더보기',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: InkWell(
            onTap: () => setState(() => _showMode = !_showMode),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  child: Icon(switch (appState.mode) {
                    UserMode.participant => Icons.person,
                    UserMode.guardian => Icons.shield_outlined,
                    UserMode.coordinator => Icons.checklist,
                    UserMode.admin => Icons.settings,
                    UserMode.elder => Icons.elderly,
                  }),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('현재: $modeLabel', style: AppTypography.title15),
                      Text(
                        modeDesc,
                        style: AppTypography.body12.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.settings, color: AppColors.primary),
              ],
            ),
          ),
        ),
        if (_showMode) ...<Widget>[
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              children:
                  <UserMode>[
                    UserMode.participant,
                    UserMode.guardian,
                    UserMode.coordinator,
                    UserMode.admin,
                  ].map((UserMode mode) {
                    final String label = switch (mode) {
                      UserMode.participant => '참가자',
                      UserMode.guardian => '보호자',
                      UserMode.coordinator => '코디네이터',
                      UserMode.admin => '관리자',
                      _ => '참가자',
                    };
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(label),
                      trailing: appState.mode == mode
                          ? const Icon(Icons.check, color: AppColors.primary)
                          : null,
                      onTap: () {
                        if (appState.elderMode) {
                          appState.setElderMode(false);
                        }
                        appState.setMode(mode);
                        if (mode == UserMode.guardian) {
                          Navigator.pushNamed(context, '/guardian');
                        } else if (mode == UserMode.coordinator) {
                          Navigator.pushNamed(context, '/coord');
                        } else if (mode == UserMode.admin) {
                          Navigator.pushNamed(context, '/admin');
                        } else {
                          Navigator.pushNamed(context, '/');
                        }
                        setState(() => _showMode = false);
                      },
                    );
                  }).toList(),
            ),
          ),
        ],
        const SizedBox(height: 8),
        ...<Map<String, Object>>[
          <String, Object>{
            'icon': Icons.account_circle_outlined,
            'label': '내 계정',
            'desc': '프로필, 로그인 정보',
          },
          <String, Object>{
            'icon': Icons.calendar_month_outlined,
            'label': '내 예약',
            'desc': '캠프 예약 내역 확인',
          },
          <String, Object>{
            'icon': Icons.watch_outlined,
            'label': '기기 연결',
            'desc': '워치, 현장 기기 상태 확인',
          },
          <String, Object>{
            'icon': Icons.notifications_none,
            'label': '알림 설정',
            'desc': '취침/산책/체크 알림 관리',
            'action': 'notify',
          },
          <String, Object>{
            'icon': Icons.share_outlined,
            'label': '공유 설정',
            'desc': '보호자 공유 범위 관리',
          },
          <String, Object>{
            'icon': Icons.storage_outlined,
            'label': '내 데이터',
            'desc': '수집 데이터 확인 · 내보내기 · 삭제',
          },
          <String, Object>{
            'icon': Icons.accessibility_new,
            'label': '접근성',
            'desc': '어르신 모드 (큰 글씨 · 간편 화면)',
            'action': 'access',
          },
          <String, Object>{
            'icon': Icons.favorite_outline,
            'label': '도움 받기',
            'desc': '긴급 도움/센터 안내/FAQ',
            'action': 'help',
          },
          <String, Object>{
            'icon': Icons.forum_outlined,
            'label': '문의하기',
            'desc': '궁금한 점을 물어보세요',
          },
        ].map((Map<String, Object> item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  item['icon']! as IconData,
                  color: AppColors.mutedForeground,
                ),
                title: Text(item['label']!.toString()),
                subtitle: Text(item['desc']!.toString()),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppColors.mutedForeground,
                ),
                onTap: () {
                  if (item['action'] == 'notify') {
                    setState(() => _showNotify = true);
                    return;
                  }
                  if (item['action'] == 'access') {
                    setState(() => _showAccessibility = true);
                    return;
                  }
                  if (item['action'] == 'help') {
                    Navigator.pushNamed(context, '/help');
                  }
                },
              ),
            ),
          );
        }),
        Text(
          '컨디션노트 v1.0',
          textAlign: TextAlign.center,
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '생활 속 상태 점검과 회복 기록',
          textAlign: TextAlign.center,
          style: AppTypography.body11.copyWith(color: const Color(0xFFD1D5DB)),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '개발자 도구',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              ...const <Map<String, String>>[
                <String, String>{
                  'label': '08 · 디테일 스펙',
                  'path': '/library/detail-spec',
                },
                <String, String>{
                  'label': '09 · 카피 라이브러리',
                  'path': '/library/copy',
                },
                <String, String>{
                  'label': '10 · 상태 라이브러리',
                  'path': '/library/states',
                },
                <String, String>{
                  'label': '13 · AI 추천 룰 스펙',
                  'path': '/library/ai-reco-rules',
                },
                <String, String>{
                  'label': '14 · AI 추천 시나리오 20세트',
                  'path': '/library/ai-reco-scenarios',
                },
                <String, String>{
                  'label': '15 · Reason→Subtype 매핑',
                  'path': '/library/ai-reco-reason-mapping',
                },
                <String, String>{
                  'label': '16 · 구현용 의사코드',
                  'path': '/library/ai-reco-pseudocode',
                },
                <String, String>{
                  'label': '17 · JSON 룰셋',
                  'path': '/library/ai-reco-json',
                },
              ].map((Map<String, String> item) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    item['label']!,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: AppColors.mutedForeground,
                  ),
                  onTap: () => Navigator.pushNamed(context, item['path']!),
                );
              }),
            ],
          ),
        ),
        if (_showNotify) _notifySheet(context),
        if (_showAccessibility) _accessSheet(context),
      ],
    );
  }

  Widget _notifySheet(BuildContext context) {
    final List<Map<String, String>> items = <Map<String, String>>[
      <String, String>{
        'key': 'bedtime',
        'title': '취침 루틴 알림',
        'desc': '잠자기 전 명상/호흡 리마인드',
      },
      <String, String>{
        'key': 'walk',
        'title': '아침 산책 리마인드',
        'desc': '가벼운 아침 산책 알림',
      },
      <String, String>{
        'key': 'evening',
        'title': '저녁 마음 체크',
        'desc': '하루 마무리 체크 알림',
      },
      <String, String>{
        'key': 'weekly',
        'title': '주간 리포트 알림',
        'desc': '이번 주 리듬 요약 알림',
      },
    ];
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SectionTitle('알림 설정'),
          const SizedBox(height: 8),
          ...items.map((Map<String, String> item) {
            final String key = item['key']!;
            return SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item['title']!),
              subtitle: Text(
                item['desc']!,
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              value: _notifications[key]!,
              onChanged: (bool value) {
                setState(() => _notifications[key] = value);
                _persist();
              },
            );
          }),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                _persist();
                setState(() => _showNotify = false);
              },
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _accessSheet(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SectionTitle('접근성'),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('어르신 모드'),
            subtitle: const Text('큰 글씨 · 간편 화면을 함께 적용'),
            value: appState.elderMode,
            onChanged: (bool value) {
              appState.setElderMode(value);
              if (value) {
                Navigator.pushNamed(context, '/elder');
              }
              _persist();
            },
          ),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                _persist();
                setState(() => _showAccessibility = false);
              },
              child: const Text('확인'),
            ),
          ),
        ],
      ),
    );
  }
}

class HelpReplacementScreen extends StatefulWidget {
  const HelpReplacementScreen({super.key});

  @override
  State<HelpReplacementScreen> createState() => _HelpReplacementScreenState();
}

class _HelpReplacementScreenState extends State<HelpReplacementScreen> {
  bool _loaded = false;
  int? _openFaq;
  String _category = 'all';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? cat = appState.readMemory(_helpFaqCategoryKey);
    final Object? open = appState.readMemory(_helpFaqOpenIndexKey);
    if (cat is String) _category = cat;
    if (open is int) _openFaq = open;
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_helpFaqCategoryKey, _category);
    appState.writeMemory(_helpFaqOpenIndexKey, _openFaq);
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> faqs = <Map<String, String>>[
      <String, String>{
        'q': '이 앱은 의료 진단 도구인가요?',
        'a': '아니요. 생활 속 상태 변화를 점검하고 필요 시 전문 기관 연결을 돕는 앱입니다.',
        'cat': 'diagnosis',
      },
      <String, String>{
        'q': '두뇌 컨디션, 마음 에너지는 무엇인가요?',
        'a': '놀이/자기평가를 기반으로 한 상태 점검 지표이며, 특정 질환 진단 의미가 아닙니다.',
        'cat': 'diagnosis',
      },
      <String, String>{
        'q': '내 데이터는 어디에 저장되나요?',
        'a': '기본적으로 앱 상태에 저장되며, 공유/리포트 기능은 동의 범위에서만 반영됩니다.',
        'cat': 'data',
      },
      <String, String>{
        'q': '유튜브 추천은 왜 제공되나요?',
        'a': '활동/명상/호흡 등 공개 콘텐츠를 상태 기반 키워드로 연결해 일상 실천을 돕습니다.',
        'cat': 'youtube',
      },
    ];
    final List<Map<String, String>> filtered = faqs
        .where(
          (Map<String, String> faq) =>
              _category == 'all' || faq['cat'] == _category,
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '도움 받기',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('긴급 도움'),
              const SizedBox(height: 8),
              Text(
                '지금 힘들거나 위험하다고 느끼시면 바로 연결할 수 있어요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '자살예방상담전화',
                      phone: '109',
                      variant: _CallVariant.emergency,
                    ),
                    child: const Text('109'),
                  ),
                  ElevatedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '정신건강 위기상담',
                      phone: '1577-0199',
                      variant: _CallVariant.emergency,
                    ),
                    child: const Text('1577-0199'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('가까운 센터 안내'),
              const SizedBox(height: 8),
              ...const <Map<String, String>>[
                <String, String>{'label': '보건소', 'phone': '1339'},
                <String, String>{'label': '정신건강복지센터', 'phone': '1577-0199'},
                <String, String>{'label': '치매안심센터', 'phone': '1899-9988'},
              ].map((Map<String, String> center) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(center['label']!, style: AppTypography.body14),
                  subtitle: Text(
                    center['phone']!,
                    style: AppTypography.body12.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  trailing: OutlinedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '${center['label']} 연결',
                      phone: center['phone']!,
                      variant: _CallVariant.referral,
                    ),
                    child: const Text('전화'),
                  ),
                );
              }),
              const SizedBox(height: 4),
              OutlinedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/referral/categories'),
                child: const Text('기관 상세 안내 보기'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('자주 묻는 질문'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                    const <Map<String, String>>[
                      <String, String>{'key': 'all', 'label': '전체'},
                      <String, String>{'key': 'diagnosis', 'label': '진단 아님'},
                      <String, String>{'key': 'data', 'label': '데이터'},
                      <String, String>{'key': 'youtube', 'label': '유튜브'},
                    ].map((Map<String, String> tab) {
                      return ChoiceChip(
                        label: Text(tab['label']!),
                        selected: tab['key'] == _category,
                        onSelected: (_) {
                          setState(() => _category = tab['key']!);
                          _persist();
                        },
                      );
                    }).toList(),
              ),
              const SizedBox(height: 8),
              ...filtered.asMap().entries.map((
                MapEntry<int, Map<String, String>> entry,
              ) {
                final int idx = entry.key;
                final Map<String, String> faq = entry.value;
                final bool opened = _openFaq == idx;
                return Column(
                  children: <Widget>[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(faq['q']!, style: AppTypography.body14),
                      trailing: Icon(
                        opened ? Icons.expand_less : Icons.expand_more,
                      ),
                      onTap: () {
                        setState(() => _openFaq = opened ? null : idx);
                        _persist();
                      },
                    ),
                    if (opened)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          faq['a']!,
                          style: AppTypography.body13.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ),
                    if (idx != filtered.length - 1) const Divider(height: 1),
                  ],
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('연결 안내'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  OutlinedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/referral/categories'),
                    child: const Text('기관 연결 안내'),
                  ),
                  OutlinedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/referral/pre-visit'),
                    child: const Text('방문 전 체크'),
                  ),
                  OutlinedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/referral/follow-up'),
                    child: const Text('연결 확인'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '이 앱은 진단·치료를 하지 않습니다. 리포트 제공, 경로 제안, 연결 지원이 핵심입니다.',
            style: AppTypography.body12.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }
}

class CoordinatorReportChecklistReplacementScreen extends StatefulWidget {
  const CoordinatorReportChecklistReplacementScreen({super.key});

  @override
  State<CoordinatorReportChecklistReplacementScreen> createState() =>
      _CoordinatorReportChecklistReplacementScreenState();
}

class _CoordinatorReportChecklistReplacementScreenState
    extends State<CoordinatorReportChecklistReplacementScreen> {
  bool _loaded = false;
  int? _expandedId = 1;
  late List<Map<String, Object>> _participants;

  static const List<Map<String, Object>> _checklistLabels =
      <Map<String, Object>>[
        <String, Object>{
          'key': 'baseline',
          'label': '기준선 완료',
          'icon': Icons.monitor_heart_outlined,
        },
        <String, Object>{
          'key': 'remeasure',
          'label': '재측정 완료',
          'icon': Icons.query_stats_outlined,
        },
        <String, Object>{
          'key': 'programLog',
          'label': '프로그램 참여 로그 1개+',
          'icon': Icons.fact_check_outlined,
        },
        <String, Object>{
          'key': 'reportGenerated',
          'label': '최종 리포트 생성',
          'icon': Icons.description_outlined,
        },
      ];

  @override
  void initState() {
    super.initState();
    _participants = _defaultParticipants();
  }

  List<Map<String, Object>> _defaultParticipants() {
    return <Map<String, Object>>[
      <String, Object>{
        'id': 1,
        'name': '김영숙',
        'checklist': <String, bool>{
          'baseline': true,
          'remeasure': true,
          'programLog': true,
          'reportGenerated': true,
        },
        'issued': false,
      },
      <String, Object>{
        'id': 2,
        'name': '박철수',
        'checklist': <String, bool>{
          'baseline': true,
          'remeasure': true,
          'programLog': true,
          'reportGenerated': false,
        },
        'issued': false,
      },
      <String, Object>{
        'id': 3,
        'name': '이순자',
        'checklist': <String, bool>{
          'baseline': true,
          'remeasure': false,
          'programLog': true,
          'reportGenerated': false,
        },
        'issued': false,
      },
      <String, Object>{
        'id': 4,
        'name': '정미경',
        'checklist': <String, bool>{
          'baseline': true,
          'remeasure': false,
          'programLog': false,
          'reportGenerated': false,
        },
        'issued': false,
      },
      <String, Object>{
        'id': 5,
        'name': '최동호',
        'checklist': <String, bool>{
          'baseline': false,
          'remeasure': false,
          'programLog': false,
          'reportGenerated': false,
        },
        'issued': false,
      },
    ];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? rawParticipants = appState.readMemory(
      _coordinatorChecklistParticipantsKey,
    );
    final Object? rawExpanded = appState.readMemory(
      _coordinatorChecklistExpandedKey,
    );
    if (rawParticipants is List) {
      _participants = rawParticipants.whereType<Map>().map((Map item) {
        final Map<String, bool> checklist = <String, bool>{};
        final Object? rawChecklist = item['checklist'];
        if (rawChecklist is Map) {
          for (final MapEntry<dynamic, dynamic> entry in rawChecklist.entries) {
            if (entry.key is String && entry.value is bool) {
              checklist[entry.key as String] = entry.value as bool;
            }
          }
        }
        return <String, Object>{
          'id': (item['id'] as num?)?.toInt() ?? 0,
          'name': (item['name'] ?? '').toString(),
          'checklist': checklist,
          'issued': item['issued'] == true,
        };
      }).toList();
    }
    if (rawExpanded is int) {
      _expandedId = rawExpanded;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_coordinatorChecklistParticipantsKey, _participants);
    appState.writeMemory(_coordinatorChecklistExpandedKey, _expandedId);
  }

  Map<String, bool> _checklistOf(Map<String, Object> participant) {
    final Object? raw = participant['checklist'];
    if (raw is Map<String, bool>) {
      return raw;
    }
    final Map<String, bool> converted = <String, bool>{};
    if (raw is Map) {
      for (final MapEntry<dynamic, dynamic> entry in raw.entries) {
        if (entry.key is String && entry.value is bool) {
          converted[entry.key as String] = entry.value as bool;
        }
      }
    }
    return converted;
  }

  bool _isAllChecked(Map<String, Object> participant) {
    final Map<String, bool> checklist = _checklistOf(participant);
    return checklist.values.every((bool value) => value);
  }

  int _checkCount(Map<String, Object> participant) {
    final Map<String, bool> checklist = _checklistOf(participant);
    return checklist.values.where((bool value) => value).length;
  }

  void _toggleCheck(int participantId, String key) {
    setState(() {
      _participants = _participants.map((Map<String, Object> participant) {
        if (participant['id'] != participantId ||
            participant['issued'] == true) {
          return participant;
        }
        final Map<String, bool> checklist = Map<String, bool>.from(
          _checklistOf(participant),
        );
        checklist[key] = !(checklist[key] ?? false);
        return <String, Object>{...participant, 'checklist': checklist};
      }).toList();
    });
    _persist();
  }

  void _issueReport(int participantId) {
    String name = '';
    setState(() {
      _participants = _participants.map((Map<String, Object> participant) {
        if (participant['id'] != participantId) {
          return participant;
        }
        name = participant['name']! as String;
        return <String, Object>{...participant, 'issued': true};
      }).toList();
    });
    _persist();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$name님 리포트 발급 완료')));
  }

  @override
  Widget build(BuildContext context) {
    final int totalCount = _participants.length;
    final int totalIssued = _participants
        .where((Map<String, Object> p) => p['issued'] == true)
        .length;
    final int totalReady = _participants
        .where(
          (Map<String, Object> p) => _isAllChecked(p) && p['issued'] != true,
        )
        .length;
    final int percent = totalCount == 0
        ? 0
        : ((totalIssued / totalCount) * 100).round();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '리포트 발급 체크리스트',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.groups,
                          size: 16,
                          color: AppColors.mutedForeground,
                        ),
                        const SizedBox(width: 6),
                        Text('전체 $totalCount명', style: AppTypography.body14),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        Text(
                          '발급 $totalIssued',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF22C55E),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '준비 $totalReady',
                          style: AppTypography.body12.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '미완 ${totalCount - totalIssued - totalReady}',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 4),
                ),
                alignment: Alignment.center,
                child: Text(
                  '$percent%',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._participants.map((Map<String, Object> participant) {
          final int id = participant['id']! as int;
          final bool issued = participant['issued'] == true;
          final bool ready = _isAllChecked(participant);
          final int checkCount = _checkCount(participant);
          final bool expanded = _expandedId == id;
          final Map<String, bool> checklist = _checklistOf(participant);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                children: <Widget>[
                  InkWell(
                    onTap: () {
                      setState(() => _expandedId = expanded ? null : id);
                      _persist();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: issued
                                  ? const Color(0xFF22C55E)
                                  : AppColors.secondary,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: issued
                                ? const Icon(
                                    Icons.check,
                                    size: 18,
                                    color: Colors.white,
                                  )
                                : Text(
                                    (participant['name']! as String).substring(
                                      0,
                                      1,
                                    ),
                                    style: AppTypography.body13.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: <Widget>[
                                Text(
                                  participant['name']! as String,
                                  style: AppTypography.title15,
                                ),
                                const SizedBox(width: 6),
                                if (issued)
                                  const _StatusPill(
                                    label: '발급 완료',
                                    color: Color(0xFF22C55E),
                                  )
                                else if (ready)
                                  const _StatusPill(
                                    label: '발급 가능',
                                    color: Color(0xFF22C55E),
                                  )
                                else
                                  _StatusPill(
                                    label: '$checkCount/4',
                                    color: const Color(0xFFF59E0B),
                                  ),
                              ],
                            ),
                          ),
                          Icon(
                            expanded ? Icons.expand_less : Icons.expand_more,
                            color: const Color(0xFF9CA3AF),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (expanded) ...<Widget>[
                    const Divider(height: 12),
                    ..._checklistLabels.map((Map<String, Object> item) {
                      final String key = item['key']! as String;
                      final bool checked = checklist[key] ?? false;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: InkWell(
                          onTap: issued ? null : () => _toggleCheck(id, key),
                          child: Container(
                            decoration: BoxDecoration(
                              color: checked
                                  ? AppColors.secondary
                                  : AppColors.background,
                              borderRadius: BorderRadius.circular(AppRadii.r10),
                              border: checked
                                  ? null
                                  : Border.all(color: const Color(0xFFE5E7EB)),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 10,
                            ),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: checked
                                        ? const Color(0xFF22C55E)
                                        : Colors.transparent,
                                    border: checked
                                        ? null
                                        : Border.all(
                                            color: const Color(0xFFD1D5DB),
                                            width: 2,
                                          ),
                                  ),
                                  alignment: Alignment.center,
                                  child: checked
                                      ? const Icon(
                                          Icons.check,
                                          size: 12,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  item['icon']! as IconData,
                                  size: 15,
                                  color: checked
                                      ? AppColors.primary
                                      : const Color(0xFF9CA3AF),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    item['label']! as String,
                                    style: AppTypography.body14.copyWith(
                                      color: checked
                                          ? const Color(0xFF0E4B2E)
                                          : const Color(0xFF374151),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    if (!issued)
                      ElevatedButton.icon(
                        onPressed: ready ? () => _issueReport(id) : null,
                        icon: Icon(
                          ready ? Icons.workspace_premium : Icons.error_outline,
                          size: 15,
                        ),
                        label: Text(ready ? '리포트 발급하기' : '체크리스트를 완료해 주세요'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size.fromHeight(44),
                          backgroundColor: ready
                              ? AppColors.primary
                              : const Color(0xFFE5E7EB),
                          foregroundColor: ready
                              ? Colors.white
                              : const Color(0xFF9CA3AF),
                        ),
                      ),
                    if (issued)
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(AppRadii.r12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            const Icon(
                              Icons.workspace_premium,
                              color: AppColors.primary,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '발급 완료',
                              style: AppTypography.title16.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
          );
        }),
        if (totalReady > 0)
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _participants = _participants.map((Map<String, Object> p) {
                  if (_isAllChecked(p)) {
                    return <String, Object>{...p, 'issued': true};
                  }
                  return p;
                }).toList();
              });
              _persist();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$totalReady명 리포트 일괄 발급 완료')),
              );
            },
            icon: const Icon(Icons.workspace_premium, size: 18),
            label: Text('준비 완료 $totalReady명 일괄 발급'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
          ),
      ],
    );
  }
}

class CoordinatorNoticeTemplateReplacementScreen extends StatefulWidget {
  const CoordinatorNoticeTemplateReplacementScreen({super.key});

  @override
  State<CoordinatorNoticeTemplateReplacementScreen> createState() =>
      _CoordinatorNoticeTemplateReplacementScreenState();
}

class _CoordinatorNoticeTemplateReplacementScreenState
    extends State<CoordinatorNoticeTemplateReplacementScreen> {
  bool _loaded = false;
  String _activeCategory = '전체';
  String _query = '';
  String? _copiedId;

  final List<Map<String, Object>> _templates = <Map<String, Object>>[
    <String, Object>{
      'id': 't1',
      'category': '측정',
      'title': '스트레스 측정 안내',
      'message': '지금 스트레스 측정하실 차례예요. QR 화면을 보여주세요. 측정은 약 2분 정도 걸려요.',
      'timing': '측정 시작 5분 전',
      'icon': Icons.monitor_heart_outlined,
      'color': const Color(0xFFFF8A3D),
    },
    <String, Object>{
      'id': 't2',
      'category': '측정',
      'title': '마음 체크 안내',
      'message': '마음 체크 시간이에요. 앱에서 "체크" 탭을 눌러 주세요. 느낌대로 편하게 골라주시면 돼요.',
      'timing': '체크 시작 시',
      'icon': Icons.favorite_outline,
      'color': const Color(0xFFFF8A3D),
    },
    <String, Object>{
      'id': 't3',
      'category': '측정',
      'title': '두뇌 놀이 안내',
      'message': '두뇌 놀이 시간이에요. 점수가 중요한 게 아니라 변화를 보기 위한 점검이에요.',
      'timing': '놀이체크 시작 시',
      'icon': Icons.psychology_alt_outlined,
      'color': const Color(0xFFFF8A3D),
    },
    <String, Object>{
      'id': 't4',
      'category': '일정',
      'title': '프로그램 시작 안내',
      'message': '잠시 후 [프로그램명]이 시작됩니다. [장소]로 이동해 주세요.',
      'timing': '시작 10분 전',
      'icon': Icons.schedule,
      'color': AppColors.primary,
    },
    <String, Object>{
      'id': 't5',
      'category': '일정',
      'title': '산책 프로그램 안내',
      'message': '숲길 산책 시간이에요. 오늘은 [코스명]을 걸어요. 물병을 챙겨주세요.',
      'timing': '산책 시작 전',
      'icon': Icons.park_outlined,
      'color': AppColors.primary,
    },
    <String, Object>{
      'id': 't6',
      'category': '식사',
      'title': '식사 안내',
      'message': '[아침/점심/저녁] 식사 시간이에요. 식당으로 이동해 주세요. 오늘 식단은 [메뉴]입니다.',
      'timing': '식사 30분 전',
      'icon': Icons.restaurant_outlined,
      'color': const Color(0xFF22C55E),
    },
    <String, Object>{
      'id': 't7',
      'category': '기상/취침',
      'title': '취침 안내',
      'message': '오늘 하루 수고하셨어요. 워치를 착용한 채 주무시면 수면이 기록돼요.',
      'timing': '취침 30분 전',
      'icon': Icons.nightlight_outlined,
      'color': const Color(0xFF7C3AED),
    },
    <String, Object>{
      'id': 't8',
      'category': '리포트',
      'title': '재측정 안내 (마지막 날)',
      'message': '오늘이 마지막 날이에요. 최종 리포트를 위해 3가지 재측정이 필요해요.',
      'timing': '마지막 날 오전',
      'icon': Icons.description_outlined,
      'color': const Color(0xFFFF8A3D),
    },
    <String, Object>{
      'id': 't9',
      'category': '리포트',
      'title': '리포트 발급 안내',
      'message': '캠프 리포트가 준비되었어요. 앱 "리포트" 탭에서 확인할 수 있어요.',
      'timing': '리포트 생성 후',
      'icon': Icons.share_outlined,
      'color': const Color(0xFFFF8A3D),
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? savedCategory = appState.readMemory(
      _coordinatorNoticeCategoryKey,
    );
    final Object? savedQuery = appState.readMemory(_coordinatorNoticeQueryKey);
    if (savedCategory is String) _activeCategory = savedCategory;
    if (savedQuery is String) _query = savedQuery;
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_coordinatorNoticeCategoryKey, _activeCategory);
    appState.writeMemory(_coordinatorNoticeQueryKey, _query);
  }

  Future<void> _copyTemplate(Map<String, Object> template) async {
    await Clipboard.setData(
      ClipboardData(text: template['message']! as String),
    );
    if (!mounted) return;
    setState(() => _copiedId = template['id']! as String);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('안내 문구를 복사했어요')));
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (mounted && _copiedId == template['id']) {
        setState(() => _copiedId = null);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = <String>[
      '전체',
      '측정',
      '일정',
      '식사',
      '기상/취침',
      '리포트',
    ];
    final List<Map<String, Object>> filtered = _templates.where((
      Map<String, Object> t,
    ) {
      if (_activeCategory != '전체' && t['category'] != _activeCategory) {
        return false;
      }
      if (_query.isEmpty) return true;
      return (t['title']! as String).contains(_query) ||
          (t['message']! as String).contains(_query);
    }).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '안내 문구 템플릿',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            hintText: '안내 문구 검색',
            prefixIcon: Icon(Icons.search),
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
          onChanged: (String v) {
            setState(() => _query = v);
            _persist();
          },
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories.map((String cat) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(cat),
                  selected: cat == _activeCategory,
                  onSelected: (_) {
                    setState(() => _activeCategory = cat);
                    _persist();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            const Icon(
              Icons.chat_bubble_outline,
              size: 14,
              color: AppColors.mutedForeground,
            ),
            const SizedBox(width: 6),
            Text(
              '복사 후 메신저/방송으로 전달하세요',
              style: AppTypography.body13.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...filtered.map((Map<String, Object> t) {
          final bool copied = _copiedId == t['id'];
          final Color color = t['color']! as Color;
          final IconData icon = t['icon']! as IconData;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: color.withValues(alpha: 0.12),
                        ),
                        alignment: Alignment.center,
                        child: Icon(icon, size: 13, color: color),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        t['category']! as String,
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(
                          t['timing']! as String,
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(t['title']! as String, style: AppTypography.title15),
                  const SizedBox(height: 4),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppRadii.r10),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      t['message']! as String,
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => _copyTemplate(t),
                    icon: Icon(copied ? Icons.check : Icons.copy, size: 16),
                    label: Text(copied ? '복사 완료' : '문구 복사'),
                  ),
                ],
              ),
            ),
          );
        }),
        if (filtered.isEmpty)
          _CardSurface(
            child: Column(
              children: <Widget>[
                const Icon(
                  Icons.forum_outlined,
                  size: 28,
                  color: Color(0xFFD1D5DB),
                ),
                const SizedBox(height: 8),
                Text(
                  '검색 결과가 없어요',
                  style: AppTypography.body14.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _query = '';
                      _activeCategory = '전체';
                    });
                    _persist();
                  },
                  child: const Text('전체 보기'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ReferralCategoryListReplacementScreen extends StatefulWidget {
  const ReferralCategoryListReplacementScreen({super.key});

  @override
  State<ReferralCategoryListReplacementScreen> createState() =>
      _ReferralCategoryListReplacementScreenState();
}

class _ReferralCategoryListReplacementScreenState
    extends State<ReferralCategoryListReplacementScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> categories = <Map<String, Object>>[
      <String, Object>{
        'title': '보건소',
        'desc': '혈압·혈당 등 기본 건강 수치가 연속으로 높게 나온 경우 무료 건강검진 연결',
        'phone': '1339',
        'color': const Color(0xFF1B7A4B),
      },
      <String, Object>{
        'title': '정신건강복지센터',
        'desc': '마음 에너지가 지속적으로 낮거나 불안이 높은 경우 전문 상담 연결',
        'phone': '1577-0199',
        'color': const Color(0xFFDC2626),
      },
      <String, Object>{
        'title': '치매안심센터',
        'desc': '두뇌 컨디션이 지속 하락하거나 기억 어려움이 있는 경우 조기 선별 안내',
        'phone': '1899-9988',
        'color': const Color(0xFF7C3AED),
      },
      <String, Object>{
        'title': '상담기관',
        'desc': '일상 스트레스/관계 고민/생활 변화 적응에 대한 전문 상담 연결',
        'phone': '1393',
        'color': const Color(0xFF0EA5E9),
      },
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '기관 연결 안내',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        ...categories.map((Map<String, Object> item) {
          final Color color = item['color']! as Color;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(item['title']! as String, style: AppTypography.title15),
                  const SizedBox(height: 4),
                  Text(
                    item['desc']! as String,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${item['title']} ${item['phone']}',
                    style: AppTypography.body12.copyWith(color: color),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () => _showCallConfirmDialog(
                          context,
                          title: '${item['title']} 연결',
                          phone: item['phone']! as String,
                          variant: (item['phone'] == '1577-0199')
                              ? _CallVariant.emergency
                              : _CallVariant.referral,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('전화하기'),
                      ),
                      OutlinedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/referral/pre-visit'),
                        child: const Text('방문 전 체크'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('지금 바로 도움이 필요하면'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  ElevatedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '24시간 도움 연결',
                      phone: '109',
                      variant: _CallVariant.emergency,
                    ),
                    child: const Text('109'),
                  ),
                  ElevatedButton(
                    onPressed: () => _showCallConfirmDialog(
                      context,
                      title: '정신건강 위기상담',
                      phone: '1577-0199',
                      variant: _CallVariant.emergency,
                    ),
                    child: const Text('1577-0199'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '이 앱의 결과는 의료 진단이 아닙니다. 필요 시 전문 기관의 도움을 받으시길 권장합니다.',
          style: AppTypography.body11.copyWith(
            color: AppColors.mutedForeground,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class PreVisitChecklistReplacementScreen extends StatefulWidget {
  const PreVisitChecklistReplacementScreen({super.key});

  @override
  State<PreVisitChecklistReplacementScreen> createState() =>
      _PreVisitChecklistReplacementScreenState();
}

class _PreVisitChecklistReplacementScreenState
    extends State<PreVisitChecklistReplacementScreen> {
  bool _loaded = false;
  final Set<String> _checked = <String>{};
  final List<Map<String, Object>> _items = <Map<String, Object>>[
    <String, Object>{
      'id': 'id-card',
      'label': '신분증',
      'desc': '주민등록증, 운전면허증, 여권 중 하나',
      'required': true,
    },
    <String, Object>{
      'id': 'report-pdf',
      'label': '컨디션노트 리포트(PDF)',
      'desc': '상담 시 도움이 될 수 있어요',
      'required': true,
    },
    <String, Object>{
      'id': 'medication',
      'label': '복용 중인 약 메모',
      'desc': '현재 복용 중 약 이름·용량',
      'required': false,
    },
    <String, Object>{
      'id': 'questions',
      'label': '궁금한 점 메모',
      'desc': '상담 시 물어볼 항목 정리',
      'required': false,
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? raw = appState.readMemory(_referralPrevisitCheckedKey);
    if (raw is List) {
      _checked.addAll(raw.whereType<String>());
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_referralPrevisitCheckedKey, _checked.toList());
  }

  @override
  Widget build(BuildContext context) {
    final int requiredCount = _items
        .where((Map<String, Object> item) => item['required'] == true)
        .length;
    final int requiredDone = _items
        .where(
          (Map<String, Object> item) =>
              item['required'] == true && _checked.contains(item['id']),
        )
        .length;
    final bool ready = requiredDone == requiredCount;
    final double progress = _checked.length / _items.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '방문 전 준비',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('준비물 체크', style: AppTypography.body14),
                  const Spacer(),
                  Text(
                    '${_checked.length}/${_items.length} 완료',
                    style: AppTypography.body12.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: progress,
                borderRadius: BorderRadius.circular(999),
                backgroundColor: AppColors.muted,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ..._items.map((Map<String, Object> item) {
          final String id = item['id']! as String;
          final bool isChecked = _checked.contains(id);
          final bool required = item['required']! as bool;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (isChecked) {
                      _checked.remove(id);
                    } else {
                      _checked.add(id);
                    }
                  });
                  _persist();
                },
                child: Row(
                  children: <Widget>[
                    Icon(
                      isChecked
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: isChecked
                          ? AppColors.primary
                          : AppColors.mutedForeground,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: <Widget>[
                              Text(
                                item['label']! as String,
                                style: AppTypography.title15,
                              ),
                              if (!required)
                                Text(
                                  '선택',
                                  style: AppTypography.body11.copyWith(
                                    color: AppColors.mutedForeground,
                                  ),
                                ),
                            ],
                          ),
                          Text(
                            item['desc']! as String,
                            style: AppTypography.body12.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('리포트 PDF 준비'),
              const SizedBox(height: 6),
              Text(
                '리포트를 미리 저장하거나 공유해 두면 방문 시 편해요.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/camp/report-export'),
                    icon: const Icon(Icons.download, size: 16),
                    label: const Text('PDF 저장'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('공유 링크를 준비했어요.')),
                      );
                    },
                    icon: const Icon(Icons.share, size: 16),
                    label: const Text('공유하기'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '이 앱은 진단이 아니라 연결을 돕습니다. 컨디션노트 결과는 생활 점검용이며 방문 시 전문가 판단이 우선입니다.',
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: ready
              ? () {
                  _persist();
                  Navigator.pushNamed(context, '/camp/report-export');
                }
              : null,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          child: Text(ready ? '준비 완료' : '필수 항목을 체크해 주세요'),
        ),
      ],
    );
  }
}

class FollowUpCheckReplacementScreen extends StatefulWidget {
  const FollowUpCheckReplacementScreen({super.key});

  @override
  State<FollowUpCheckReplacementScreen> createState() =>
      _FollowUpCheckReplacementScreenState();
}

class _FollowUpCheckReplacementScreenState
    extends State<FollowUpCheckReplacementScreen> {
  bool _loaded = false;
  String? _answer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? saved = appState.readMemory(_referralFollowupAnswerKey);
    if (saved is String) {
      _answer = saved;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_referralFollowupAnswerKey, _answer);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            ),
            Text(
              '연결 확인',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _SectionTitle('안내받은 기관/상담에 연결해보셨나요?'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  ChoiceChip(
                    label: const Text('네, 연결했어요'),
                    selected: _answer == 'yes',
                    onSelected: (_) {
                      setState(() => _answer = 'yes');
                      _persist();
                    },
                  ),
                  ChoiceChip(
                    label: const Text('아니오, 아직이요'),
                    selected: _answer == 'no',
                    onSelected: (_) {
                      setState(() => _answer = 'no');
                      _persist();
                    },
                  ),
                  ChoiceChip(
                    label: const Text('아직 고민 중이에요'),
                    selected: _answer == 'thinking',
                    onSelected: (_) {
                      setState(() => _answer = 'thinking');
                      _persist();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (_answer == 'yes') ...<Widget>[
          _CardSurface(
            child: Column(
              children: <Widget>[
                const Text('🎉', style: TextStyle(fontSize: 36)),
                const SizedBox(height: 4),
                Text(
                  '잘 하셨어요!',
                  style: AppTypography.title16.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '전문가와의 상담은 건강한 선택이에요.',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, '/report'),
            child: const Text('리포트 보기'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/'),
            child: const Text('홈으로 돌아가기'),
          ),
        ],
        if (_answer == 'no' || _answer == 'thinking') ...<Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _answer == 'no' ? '괜찮아요, 준비될 때 연락하시면 돼요.' : '천천히 생각하셔도 괜찮아요.',
                  style: AppTypography.title15,
                ),
                const SizedBox(height: 4),
                Text(
                  '아래에서 바로 전화하거나, 방문 준비물과 리포트를 다시 볼 수 있어요.',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: () => _showCallConfirmDialog(
                        context,
                        title: '보건소 상담',
                        phone: '1339',
                        variant: _CallVariant.referral,
                      ),
                      child: const Text('보건소 1339'),
                    ),
                    OutlinedButton(
                      onPressed: () => _showCallConfirmDialog(
                        context,
                        title: '정신건강 상담',
                        phone: '1577-0199',
                        variant: _CallVariant.emergency,
                      ),
                      child: const Text('정신건강 1577-0199'),
                    ),
                    OutlinedButton(
                      onPressed: () => _showCallConfirmDialog(
                        context,
                        title: '치매안심센터',
                        phone: '1899-9988',
                        variant: _CallVariant.referral,
                      ),
                      child: const Text('치매안심 1899-9988'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('이렇게 하시면 돼요'),
                const SizedBox(height: 8),
                ...const <String>[
                  '1. 전화로 상담 예약하기',
                  '2. 날짜를 정하고 방문 준비하기',
                  '3. 리포트와 준비물 가지고 방문하기',
                ].map(
                  (String step) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(step, style: AppTypography.body13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/referral/categories'),
            child: const Text('기관 안내 다시 보기'),
          ),
          OutlinedButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/referral/pre-visit'),
            child: const Text('방문 준비물 다시 보기'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, '/report'),
            child: const Text('리포트 다시 보기'),
          ),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, '/'),
            child: const Text('홈으로 돌아가기'),
          ),
        ],
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(AppRadii.r14),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(
            '이 앱은 치료/관리를 하지 않습니다. 리포트 제공, 경로 제안, 기관 연결 지원을 제공합니다.',
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
      ],
    );
  }
}

class CoordinatorHomeReplacementScreen extends StatefulWidget {
  const CoordinatorHomeReplacementScreen({super.key});

  @override
  State<CoordinatorHomeReplacementScreen> createState() =>
      _CoordinatorHomeReplacementScreenState();
}

class _CoordinatorHomeReplacementScreenState
    extends State<CoordinatorHomeReplacementScreen> {
  bool _loaded = false;
  String _activeTab = 'dashboard';
  final List<String> _participants = <String>[
    '김영숙',
    '박철수',
    '이순자',
    '정미경',
    '최동호',
  ];
  final List<String> _programs = <String>['아침 명상', '숲길 걷기', '미술 활동', '스트레칭'];
  Set<String> _stressMeasured = <String>{'김영숙', '이순자'};
  Set<String> _playStarted = <String>{'이순자'};
  late Map<String, Set<String>> _attendance;

  @override
  void initState() {
    super.initState();
    _attendance = <String, Set<String>>{
      for (final String program in _programs) program: <String>{},
    };
    _attendance['아침 명상'] = <String>{'김영숙', '이순자'};
    _attendance['숲길 걷기'] = <String>{'김영숙'};
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? tab = appState.readMemory(_coordinatorActiveTabKey);
    final Object? stress = appState.readMemory(_coordinatorStressMeasuredKey);
    final Object? play = appState.readMemory(_coordinatorPlayStartedKey);
    final Object? attendance = appState.readMemory(_coordinatorAttendanceKey);
    if (tab is String) _activeTab = tab;
    if (stress is List) {
      _stressMeasured = stress.whereType<String>().toSet();
    }
    if (play is List) {
      _playStarted = play.whereType<String>().toSet();
    }
    if (attendance is Map) {
      final Map<String, Set<String>> mapped = <String, Set<String>>{};
      for (final String program in _programs) {
        final Object? value = attendance[program];
        if (value is List) {
          mapped[program] = value.whereType<String>().toSet();
        } else {
          mapped[program] = <String>{};
        }
      }
      _attendance = mapped;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_coordinatorActiveTabKey, _activeTab);
    appState.writeMemory(
      _coordinatorStressMeasuredKey,
      _stressMeasured.toList(),
    );
    appState.writeMemory(_coordinatorPlayStartedKey, _playStarted.toList());
    appState.writeMemory(_coordinatorAttendanceKey, <String, List<String>>{
      for (final MapEntry<String, Set<String>> entry in _attendance.entries)
        entry.key: entry.value.toList(),
    });
  }

  String _statusOf(String name) {
    if (_playStarted.contains(name)) return '놀이체크 진행';
    if (_stressMeasured.contains(name)) return '측정 완료';
    final bool hasAttendance = _attendance.values.any(
      (Set<String> names) => names.contains(name),
    );
    if (hasAttendance) return '출석 확인';
    return '대기';
  }

  @override
  Widget build(BuildContext context) {
    final int stressDone = _stressMeasured.length;
    final int attendanceDone = _attendance.values
        .where((Set<String> names) => names.isNotEmpty)
        .length;
    final int playDone = _playStarted.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            const Icon(Icons.groups, size: 16, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              '코디네이터 모드',
              style: AppTypography.body12.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '오늘 할 일',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              const <Map<String, String>>[
                <String, String>{'key': 'dashboard', 'label': '대시보드'},
                <String, String>{'key': 'stress', 'label': '스트레스'},
                <String, String>{'key': 'attendance', 'label': '출석'},
                <String, String>{'key': 'play', 'label': '놀이체크'},
              ].map((Map<String, String> tab) {
                return ChoiceChip(
                  label: Text(tab['label']!),
                  selected: _activeTab == tab['key'],
                  onSelected: (_) {
                    setState(() => _activeTab = tab['key']!);
                    _persist();
                  },
                );
              }).toList(),
        ),
        const SizedBox(height: 8),
        if (_activeTab == 'dashboard') ...<Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('오늘 태스크'),
                const SizedBox(height: 8),
                ...<Map<String, String>>[
                  <String, String>{
                    'title': '스트레스 측정',
                    'count': '$stressDone/${_participants.length}명',
                    'tab': 'stress',
                  },
                  <String, String>{
                    'title': '프로그램 출석',
                    'count': '$attendanceDone/${_programs.length}개',
                    'tab': 'attendance',
                  },
                  <String, String>{
                    'title': '놀이체크 세션',
                    'count': '$playDone/${_participants.length}명',
                    'tab': 'play',
                  },
                ].map((Map<String, String> task) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(task['title']!),
                    trailing: Text(
                      task['count']!,
                      style: AppTypography.body12.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    onTap: () {
                      setState(() => _activeTab = task['tab']!);
                      _persist();
                    },
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('참가자 현황'),
                const SizedBox(height: 8),
                ..._participants.map((String name) {
                  final String status = _statusOf(name);
                  final Color statusColor = switch (status) {
                    '놀이체크 진행' => const Color(0xFF7C3AED),
                    '측정 완료' => const Color(0xFF22C55E),
                    '출석 확인' => AppColors.primary,
                    _ => const Color(0xFFF59E0B),
                  };
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: AppColors.primary,
                      child: Text(
                        name.substring(0, 1),
                        style: AppTypography.body13,
                      ),
                    ),
                    title: Text(name),
                    subtitle: Text(status),
                    trailing: _StatusPill(label: status, color: statusColor),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  '/coordinator/report-checklist',
                ),
                child: const Text('리포트 발급 체크리스트'),
              ),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  '/coordinator/notice-template',
                ),
                child: const Text('안내 문구 템플릿'),
              ),
            ],
          ),
        ] else if (_activeTab == 'stress') ...<Widget>[
          TextButton(
            onPressed: () {
              setState(() => _activeTab = 'dashboard');
              _persist();
            },
            child: const Text('← 대시보드로'),
          ),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('스트레스 측정 입력'),
                const SizedBox(height: 8),
                ..._participants.map((String name) {
                  final bool measured = _stressMeasured.contains(name);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(name),
                    subtitle: Text(measured ? '측정 완료' : '입력 대기'),
                    trailing: OutlinedButton(
                      onPressed: () {
                        setState(() => _stressMeasured.add(name));
                        _persist();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$name 측정값 입력 처리')),
                        );
                      },
                      child: const Text('기기 측정값 입력'),
                    ),
                  );
                }),
              ],
            ),
          ),
        ] else if (_activeTab == 'attendance') ...<Widget>[
          TextButton(
            onPressed: () {
              setState(() => _activeTab = 'dashboard');
              _persist();
            },
            child: const Text('← 대시보드로'),
          ),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('프로그램 출석 체크'),
                const SizedBox(height: 8),
                ..._programs.map((String program) {
                  final Set<String> checked = _attendance[program]!;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppRadii.r12),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(program, style: AppTypography.title15),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _participants.map((String name) {
                              return FilterChip(
                                label: Text(name),
                                selected: checked.contains(name),
                                onSelected: (bool selected) {
                                  setState(() {
                                    if (selected) {
                                      checked.add(name);
                                    } else {
                                      checked.remove(name);
                                    }
                                  });
                                  _persist();
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ] else ...<Widget>[
          TextButton(
            onPressed: () {
              setState(() => _activeTab = 'dashboard');
              _persist();
            },
            child: const Text('← 대시보드로'),
          ),
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _SectionTitle('놀이체크 세션'),
                const SizedBox(height: 8),
                ..._participants.map((String name) {
                  final bool started = _playStarted.contains(name);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(name),
                    subtitle: Text(started ? '진행 중' : '대기 중'),
                    trailing: ElevatedButton(
                      onPressed: () {
                        setState(() => _playStarted.add(name));
                        _persist();
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('$name 세션 시작')));
                      },
                      child: Text(started ? '진행 중' : '세션 시작'),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('새 세션 시작 (QR 스캔)')),
                  ),
                  child: const Text('새 세션 시작 (QR 스캔)'),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class LibraryDetailSpecReplacementScreen extends StatefulWidget {
  const LibraryDetailSpecReplacementScreen({super.key});

  @override
  State<LibraryDetailSpecReplacementScreen> createState() =>
      _LibraryDetailSpecReplacementScreenState();
}

class _LibraryDetailSpecReplacementScreenState
    extends State<LibraryDetailSpecReplacementScreen> {
  bool _loaded = false;
  String _activeSection = 'segment';
  String _modeKey = 'daily';
  int _stepperVal = 65;
  bool _consentA = true;
  bool _consentB = false;
  final Map<String, bool> _planItems = <String, bool>{
    '아침 스트레칭 8분': false,
    '호흡 명상 10분': true,
    '저녁 수면 루틴': false,
  };

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? section = appState.readMemory(_libraryDetailSectionKey);
    if (section is String) {
      _activeSection = section;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_libraryDetailSectionKey, _activeSection);
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> sections = <Map<String, String>>[
      <String, String>{'key': 'segment', 'label': '① ModeSwitch'},
      <String, String>{'key': 'sync', 'label': '② SyncStatusPill'},
      <String, String>{'key': 'rhythm', 'label': '③ RhythmScore'},
      <String, String>{'key': 'metric', 'label': '④ MetricCard'},
      <String, String>{'key': 'reco', 'label': '⑤ Recommendation'},
      <String, String>{'key': 'youtube', 'label': '⑥ YouTubeResult'},
      <String, String>{'key': 'explain', 'label': '⑦ ExplainWhy'},
      <String, String>{'key': 'stepper', 'label': '⑧ StepperInput'},
      <String, String>{'key': 'plan', 'label': '⑨ DailyPlan'},
      <String, String>{'key': 'safety', 'label': '⑩ SafetyConfirm'},
      <String, String>{'key': 'consent', 'label': '⑪ ConsentToggle'},
    ];
    return _LibraryDocLayout(
      title: '08 · 디테일 스펙',
      subtitle: '컴포넌트 variant/상태/인터랙션 스펙 라이브러리',
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: sections.map((Map<String, String> section) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(section['label']!, style: AppTypography.body12),
                  selected: _activeSection == section['key'],
                  onSelected: (_) {
                    setState(() => _activeSection = section['key']!);
                    _persist();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        ..._buildSectionWidgets(context),
      ],
    );
  }

  List<Widget> _buildSectionWidgets(BuildContext context) {
    switch (_activeSection) {
      case 'segment':
        return <Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _SectionTitle('CMP/Segment/ModeSwitch'),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  selected: <String>{_modeKey},
                  showSelectedIcon: false,
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(value: 'daily', label: Text('일상')),
                    ButtonSegment<String>(value: 'camp', label: Text('캠프')),
                  ],
                  onSelectionChanged: (Set<String> values) =>
                      setState(() => _modeKey = values.first),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  selected: const <String>{'weekly'},
                  showSelectedIcon: false,
                  segments: const <ButtonSegment<String>>[
                    ButtonSegment<String>(value: 'camp', label: Text('캠프 리포트')),
                    ButtonSegment<String>(
                      value: 'weekly',
                      label: Text('주간 리듬'),
                    ),
                    ButtonSegment<String>(
                      value: 'monthly',
                      label: Text('월간 리듬'),
                    ),
                  ],
                  onSelectionChanged: (_) {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('선택 영역 높이 44px 이상 확보, 탭 역할(role=tablist) 유지'),
        ];
      case 'sync':
        return <Widget>[
          _CardSurface(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const <Widget>[
                _StatusPill(label: '동기화됨', color: Color(0xFF22C55E)),
                _StatusPill(label: '동기화 필요', color: Color(0xFFF59E0B)),
                _StatusPill(label: '동기화 실패', color: Color(0xFFDC2626)),
                _StatusPill(label: '오프라인 저장 중', color: Color(0xFF6B7280)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('실패/필요 상태에선 재시도 CTA를 제공'),
        ];
      case 'rhythm':
        return <Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const <Widget>[
                _SectionTitle('CMP/Card/RhythmScore'),
                SizedBox(height: 8),
                _ProgressRow(
                  label: '수면 규칙성',
                  score: 62,
                  color: AppColors.primary,
                ),
                _ProgressRow(label: '활동량', score: 58, color: Color(0xFF22C55E)),
                _ProgressRow(
                  label: '스트레스',
                  score: 45,
                  color: Color(0xFFF59E0B),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('게이지 + 비유 + Primary/Secondary CTA 2개 구조'),
        ];
      case 'metric':
        return <Widget>[
          _CardSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _SectionTitle('CMP/Card/Metric'),
                const SizedBox(height: 8),
                _metricRow('수면', '5.2시간', '-18%', const Color(0xFFF59E0B)),
                _metricRow('활동', '4,280걸음', '+8%', const Color(0xFF22C55E)),
                _metricRow('스트레스', '62점', '+12%', const Color(0xFFF97316)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote(
            'normal/compact/expanded/empty/loading/error variant 유지',
          ),
        ];
      case 'reco':
        return <Widget>[
          _CardSurface(
            child: FittedBox(
              alignment: Alignment.centerLeft,
              child: RecommendationCard(
                visualState: RecommendationVisualState.normal,
                enableInteractions: false,
              ),
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('category/intensity/duration/why/CTA + 외부 이동 안내 포함'),
        ];
      case 'youtube':
        return <Widget>[
          _CardSurface(
            child: Column(
              children: const <Widget>[
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.play_circle_outline,
                    color: AppColors.accent,
                  ),
                  title: Text('시니어 맞춤 10분 전신 스트레칭'),
                  subtitle: Text('건강TV · 10:23'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.play_circle_outline,
                    color: AppColors.accent,
                  ),
                  title: Text('5분 호흡 명상 가이드'),
                  subtitle: Text('마음챙김 · 5:45'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('로딩/오류/빈결과 상태를 모두 제공'),
        ];
      case 'explain':
        return <Widget>[
          _CardSurface(
            child: ElevatedButton(
              onPressed: () => _showSimpleSheet(
                context,
                '왜 이렇게 나왔나요?',
                '깊은 수면 부족 → 회복 속도 저하 → 스트레스 상승',
              ),
              child: const Text('바텀시트 열기'),
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('70% 높이, sticky CTA, 단계형 스토리'),
        ];
      case 'stepper':
        return <Widget>[
          _CardSurface(
            child: Row(
              children: <Widget>[
                IconButton(
                  onPressed: () => setState(
                    () => _stepperVal = (_stepperVal - 1).clamp(0, 100),
                  ),
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text('$_stepperVal점', style: AppTypography.title16),
                IconButton(
                  onPressed: () => setState(
                    () => _stepperVal = (_stepperVal + 1).clamp(0, 100),
                  ),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('+/- 버튼 48px 이상, min/max 가이드 유지'),
        ];
      case 'plan':
        return <Widget>[
          _CardSurface(
            child: Column(
              children: _planItems.entries
                  .map(
                    (MapEntry<String, bool> item) => CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(item.key),
                      value: item.value,
                      onChanged: (bool? value) =>
                          setState(() => _planItems[item.key] = value ?? false),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('1~3개 체크 + 진행률 + 완료 후 한 줄 기록 CTA'),
        ];
      case 'safety':
        return <Widget>[
          _CardSurface(
            child: Column(
              children: <Widget>[
                OutlinedButton(
                  onPressed: () => _showSimpleDialog(
                    context,
                    '지금 연결할까요?',
                    '가까운 기관으로 연결을 도와드릴게요.',
                  ),
                  child: const Text('연계 확인 다이얼로그'),
                ),
                OutlinedButton(
                  onPressed: () => _showSimpleDialog(
                    context,
                    '지금 바로 도움을 받을까요?',
                    '긴급 상황 시 즉시 도움을 연결합니다.',
                  ),
                  child: const Text('긴급 다이얼로그'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('2단계 확인(버튼→모달→전화/취소)'),
        ];
      case 'consent':
        return <Widget>[
          _CardSurface(
            child: Column(
              children: <Widget>[
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('필수 · 서비스 운영 데이터'),
                  value: _consentA,
                  onChanged: (bool value) => setState(() => _consentA = value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('선택 · 익명 통계 제공'),
                  value: _consentB,
                  onChanged: (bool value) => setState(() => _consentB = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _librarySpecNote('필수/선택 뱃지 + 상세 설명 + 철회 UX'),
        ];
      default:
        return <Widget>[const SizedBox.shrink()];
    }
  }

  Widget _metricRow(String title, String value, String change, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: <Widget>[
          Expanded(child: Text(title, style: AppTypography.body14)),
          Text(value, style: AppTypography.title15),
          const SizedBox(width: 8),
          Text(change, style: AppTypography.body12.copyWith(color: color)),
        ],
      ),
    );
  }
}

class LibraryCopyReplacementScreen extends StatefulWidget {
  const LibraryCopyReplacementScreen({super.key});

  @override
  State<LibraryCopyReplacementScreen> createState() =>
      _LibraryCopyReplacementScreenState();
}

class _LibraryCopyReplacementScreenState
    extends State<LibraryCopyReplacementScreen> {
  bool _loaded = false;
  String _active = 'fixed';
  String? _copiedId;

  static const List<Map<String, String>> _entries = <Map<String, String>>[
    <String, String>{
      'id': 'ID-01',
      'section': 'fixed',
      'title': '앱 고정 문구',
      'copy': '생활 속 상태를 함께 점검하고 회복 루틴을 기록해요.',
      'note': '홈 상단',
    },
    <String, String>{
      'id': 'ID-02',
      'section': 'fixed',
      'title': '리포트 고정 문구',
      'copy': '이 리포트는 의료 진단이 아닌 생활 지표 변화 안내입니다.',
      'note': '리포트 상단',
    },
    <String, String>{
      'id': 'TONE-01',
      'section': 'tone',
      'title': '톤 가이드',
      'copy': '~도움이 될 수 있어요 / ~해보세요',
      'note': '확언 금지',
    },
    <String, String>{
      'id': 'EXT-01',
      'section': 'external',
      'title': '외부 이동 안내',
      'copy': '외부(YouTube)로 이동합니다.',
      'note': 'YouTube CTA 하단',
    },
    <String, String>{
      'id': 'DATA-01',
      'section': 'data',
      'title': '익명화 안내',
      'copy': '이름 없이 통계로만 사용되며 언제든 철회할 수 있어요.',
      'note': '동의 화면',
    },
    <String, String>{
      'id': 'QA-01',
      'section': 'quality',
      'title': '측정 품질',
      'copy': '오늘 컨디션에 따라 결과가 달라질 수 있어요.',
      'note': '측정 결과 하단',
    },
    <String, String>{
      'id': 'REF-01',
      'section': 'referral',
      'title': '연계 안내 톤',
      'copy': '필요 시 가까운 공공기관/상담기관으로 연결을 도와드립니다.',
      'note': '연계 화면',
    },
    <String, String>{
      'id': 'DIS-01',
      'section': 'disclaimer',
      'title': '면책 문구',
      'copy': '이 결과는 치료/진단이 아닌 생활 점검용입니다.',
      'note': '리포트/결과',
    },
    <String, String>{
      'id': 'ST-01',
      'section': 'status',
      'title': '상태 문구',
      'copy': '동기화됨 / 동기화 필요 / 동기화 실패 / 오프라인 저장 중',
      'note': '상태칩',
    },
    <String, String>{
      'id': 'FBD-01',
      'section': 'forbidden',
      'title': '금지 표현',
      'copy': '반드시 ~하세요 / 확실히 ~됩니다',
      'note': '사용 금지',
    },
    <String, String>{
      'id': 'TST-01',
      'section': 'toast',
      'title': '토스트 문구',
      'copy': '저장했어요 / 동기화가 완료됐어요',
      'note': '행동 피드백',
    },
    <String, String>{
      'id': 'EMP-01',
      'section': 'empty',
      'title': '빈값/오류 문구',
      'copy': '데이터를 불러올 수 없어요. 잠시 후 다시 시도해 주세요.',
      'note': 'empty/error',
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? section = appState.readMemory(_libraryCopySectionKey);
    if (section is String) {
      _active = section;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_libraryCopySectionKey, _active);
  }

  Future<void> _copyEntry(Map<String, String> entry) async {
    await Clipboard.setData(ClipboardData(text: entry['copy']!));
    if (!mounted) return;
    setState(() => _copiedId = entry['id']);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${entry['id']} 복사됨')));
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> sections = <Map<String, String>>[
      <String, String>{'key': 'fixed', 'label': '앱 고정 문구'},
      <String, String>{'key': 'tone', 'label': '톤 가이드'},
      <String, String>{'key': 'external', 'label': '외부 링크'},
      <String, String>{'key': 'data', 'label': '데이터/동의'},
      <String, String>{'key': 'quality', 'label': '측정 품질'},
      <String, String>{'key': 'referral', 'label': '연계 안내'},
      <String, String>{'key': 'disclaimer', 'label': '디스클레이머'},
      <String, String>{'key': 'status', 'label': '상태 문구'},
      <String, String>{'key': 'forbidden', 'label': '금지 표현'},
      <String, String>{'key': 'toast', 'label': '토스트'},
      <String, String>{'key': 'empty', 'label': '빈값/오류'},
    ];
    final List<Map<String, String>> filtered = _entries
        .where((Map<String, String> e) => e['section'] == _active)
        .toList();
    return _LibraryDocLayout(
      title: '09 · 카피 라이브러리',
      subtitle: 'Prompt 3 마이크로카피 레퍼런스',
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: sections.map((Map<String, String> section) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(section['label']!, style: AppTypography.body12),
                  selected: _active == section['key'],
                  onSelected: (_) {
                    setState(() => _active = section['key']!);
                    _persist();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: Row(
            children: <Widget>[
              const Icon(Icons.copy, size: 14, color: AppColors.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '카드를 탭하면 문구가 복사됩니다.',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        ...filtered.map((Map<String, String> item) {
          final bool copied = _copiedId == item['id'];
          final bool isForbidden = item['section'] == 'forbidden';
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: InkWell(
                onTap: () => _copyEntry(item),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text(
                          item['id']!,
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item['title']!,
                            style: AppTypography.title15,
                          ),
                        ),
                        Icon(
                          copied ? Icons.check : Icons.copy,
                          size: 16,
                          color: copied
                              ? AppColors.primary
                              : AppColors.mutedForeground,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      decoration: BoxDecoration(
                        color: isForbidden
                            ? const Color(0xFFFEE2E2)
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(AppRadii.r10),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        item['copy']!,
                        style: AppTypography.body14.copyWith(
                          color: isForbidden
                              ? const Color(0xFF991B1B)
                              : const Color(0xFF374151),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['note']!,
                      style: AppTypography.body11.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class LibraryStatesReplacementScreen extends StatefulWidget {
  const LibraryStatesReplacementScreen({super.key});

  @override
  State<LibraryStatesReplacementScreen> createState() =>
      _LibraryStatesReplacementScreenState();
}

class _LibraryStatesReplacementScreenState
    extends State<LibraryStatesReplacementScreen> {
  bool _loaded = false;
  String _active = 'empty';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? section = appState.readMemory(_libraryStatesSectionKey);
    if (section is String) {
      _active = section;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_libraryStatesSectionKey, _active);
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> sections = <Map<String, String>>[
      <String, String>{'key': 'empty', 'label': 'Empty'},
      <String, String>{'key': 'error', 'label': 'Error'},
      <String, String>{'key': 'offline', 'label': 'Offline'},
      <String, String>{'key': 'permission', 'label': 'Permission'},
      <String, String>{'key': 'skeleton', 'label': 'Skeleton'},
      <String, String>{'key': 'sync', 'label': 'Sync 실패'},
    ];
    return _LibraryDocLayout(
      title: '10 · 상태 라이브러리',
      subtitle: 'Empty/Error/Offline/PermissionDenied/Skeleton/Sync 상태 화면',
      children: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: sections.map((Map<String, String> section) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(section['label']!),
                  selected: _active == section['key'],
                  onSelected: (_) {
                    setState(() => _active = section['key']!);
                    _persist();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
        ..._stateWidgets(),
      ],
    );
  }

  List<Widget> _stateWidgets() {
    switch (_active) {
      case 'empty':
        return const <Widget>[
          _LibraryStateScreenCard(
            icon: Icons.watch_outlined,
            title: '워치 연결이 필요해요',
            description: '수면과 활동 데이터를 기반으로 리듬 점수를 계산해요.',
            subDescription: '워치 없이도 마음 체크와 두뇌 놀이는 가능해요.',
            primaryCta: '워치 연결하기',
          ),
          SizedBox(height: 8),
          _LibraryStateScreenCard(
            icon: Icons.inbox_outlined,
            title: '아직 계획이 없어요',
            description: '추천에서 오늘 계획에 넣어보세요.',
            primaryCta: '추천 보러 가기',
          ),
        ];
      case 'error':
        return const <Widget>[
          _LibraryStateScreenCard(
            icon: Icons.error_outline,
            title: '데이터를 불러올 수 없어요',
            description: '인터넷 연결을 확인하거나 잠시 후 다시 시도해 주세요.',
            subDescription: '기록은 안전하게 보관되고 있어요.',
            primaryCta: '다시 시도',
            variant: 'error',
          ),
        ];
      case 'offline':
        return const <Widget>[
          _LibraryStateScreenCard(
            icon: Icons.wifi_off,
            title: '인터넷이 연결되지 않았어요',
            description: '기록과 체크는 계속 할 수 있어요.',
            subDescription: '연결되면 자동으로 동기화할게요.',
            primaryCta: '다시 확인',
            variant: 'offline',
          ),
        ];
      case 'permission':
        return const <Widget>[
          _LibraryStateScreenCard(
            icon: Icons.shield_outlined,
            title: '알림 권한이 꺼져 있어요',
            description: '취침 루틴 알림이나 체크 리마인드를 받으려면 알림을 허용해 주세요.',
            subDescription: '알림 없이도 앱은 정상적으로 사용할 수 있어요.',
            primaryCta: '설정에서 허용하기',
            secondaryCta: '나중에',
            variant: 'warning',
          ),
        ];
      case 'skeleton':
        return <Widget>[
          _CardSurface(
            child: Column(
              children: <Widget>[
                _skeletonLine(width: 120, height: 14),
                const SizedBox(height: 8),
                _skeletonLine(width: double.infinity, height: 10),
                const SizedBox(height: 6),
                _skeletonLine(width: 220, height: 10),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _skeletonLine(width: double.infinity, height: 40),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _skeletonLine(width: double.infinity, height: 40),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ];
      case 'sync':
      default:
        return const <Widget>[
          _LibraryStateScreenCard(
            icon: Icons.sync_problem,
            title: '동기화에 실패했어요',
            description: '서버와 연결이 끊어졌어요. 인터넷 상태를 확인한 뒤 다시 시도해 보세요.',
            subDescription: '기록은 안전하게 보관되고 있어요.',
            primaryCta: '다시 동기화',
            variant: 'error',
          ),
        ];
    }
  }

  Widget _skeletonLine({required double width, required double height}) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.muted,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}

class LibraryAiRecoRulesReplacementScreen extends StatelessWidget {
  const LibraryAiRecoRulesReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LibraryDocLayout(
      title: '13 · AI 추천 룰 스펙',
      subtitle: 'A~I 섹션: 톤/정규화/카테고리/칩/서브타입/UNKNOWN/중복/Reason/UI 연결',
      children: <Widget>[
        _CardSurface(
          child: Text(
            '이 문서는 AI 추천 → 카테고리 → YouTube 검색어 칩 3개 시스템의 룰 스펙입니다. '
            '의료 진단/치료가 아니라 생활 리듬 가이드 + 외부 콘텐츠 연결이며, 추천 이유를 함께 제공합니다.',
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF0E4B2E),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _librarySpecNote(
          '문서형 규칙 화면이며 임상 판단을 대체하지 않습니다. 위험 신호는 기관 연결 CTA를 우선합니다.',
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            initiallyExpanded: true,
            title: Text('A. 제품 톤/주의 (고정)', style: AppTypography.title15),
            leading: const Icon(
              Icons.shield_outlined,
              size: 16,
              color: Color(0xFFDC2626),
            ),
            children: <Widget>[
              _ruleBullet('"진단/치료/처방/확정" 표현 금지'),
              _ruleBullet('"~일 수 있어요 / ~해보세요 / 도움이 될 수 있어요" 톤 유지'),
              _ruleBullet('결과 화면에 "외부(YouTube)로 이동합니다" 고정 표기'),
              _ruleBullet('위험 신호 시 콘텐츠 추천보다 도움 연결 CTA를 우선 표시'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('B. 입력 → 상태(3단계) 정규화', style: AppTypography.title15),
            leading: const Icon(
              Icons.data_object,
              size: 16,
              color: Color(0xFF0EA5E9),
            ),
            children: <Widget>[
              _ruleSubTitle('입력 원천'),
              _ruleBullet('수면/활동/피로/스트레스/리듬 안정도 데이터를 사용'),
              _ruleSubTitle('정규화 규칙'),
              _ruleBullet('기준선(최근 7일 평균)이 있으면 상대 비교를 1순위로 사용'),
              _ruleBullet('기준선이 없으면 완화된 절대 기준으로 분류 (단정 금지)'),
              _ruleBullet('데이터가 없으면 UNKNOWN으로 표기하고 안전한 기본 추천으로 제한'),
              const SizedBox(height: 4),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppRadii.r10),
                ),
                padding: const EdgeInsets.all(10),
                child: Text(
                  '상태 값: GOOD / OK / WARN / UNKNOWN',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('C. 추천 카테고리 선택 규칙', style: AppTypography.title15),
            leading: const Icon(
              Icons.flag_outlined,
              size: 16,
              color: Color(0xFFEA580C),
            ),
            children: <Widget>[
              _ruleCodeBlock('''우선순위 규칙:
1) sleep==WARN || rhythm==WARN  -> SLEEP
2) else if stress==WARN || fatigue==WARN -> MEDITATION
3) else if activity==WARN && fatigue!=WARN -> EXERCISE
4) else -> FOOD
5) goalOverride는 WARN이 없을 때만 허용'''),
              const SizedBox(height: 8),
              _ruleSubTitle('카테고리별 Why 템플릿'),
              _ruleBullet('수면: "배터리 충전부터 도와줄게요."'),
              _ruleBullet('명상: "긴장 풀기부터 해보면 좋아요."'),
              _ruleBullet('운동: "가볍게 몸을 깨우는 움직임을 추천해요."'),
              _ruleBullet('식단: "부담 없는 식사 아이디어로 리듬을 유지해볼까요?"'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              'D. 칩 3개 생성 규칙 (짧게/대안/조금 더)',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.layers_outlined,
              size: 16,
              color: Color(0xFF7C3AED),
            ),
            children: <Widget>[
              _ruleBullet('Chip1: 가장 쉬운 짧은 옵션 (5~10분, 초보/시니어/가벼움)'),
              _ruleBullet('Chip2: 대안 포맷 (앉아서/누워서/걷기 등)'),
              _ruleBullet('Chip3: 조금 더 (10~20분 또는 루틴형)'),
              const SizedBox(height: 4),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(AppRadii.r10),
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '칩 다양성 규칙',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: 4),
                    _ruleBullet('3개 칩은 형태/포지션/맥락이 달라야 함 (호흡만 3개 금지)'),
                    _ruleBullet('동일 단어 반복 칩 3개 금지'),
                    _ruleBullet('사용자 선호(영상 길이/강도)를 Chip1·Chip2에 우선 반영'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              'E. 서브타입 + 번들 (템플릿 3개 묶음)',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.route_outlined,
              size: 16,
              color: AppColors.primary,
            ),
            children: <Widget>[
              _ruleSubTitle('SLEEP (S1~S5)'),
              _subtypeBundleRow(
                'S1_BedtimePrep',
                '수면-05 / 수면-03 / 수면-02',
                const Color(0xFF0EA5E9),
              ),
              _subtypeBundleRow(
                'S2_FragmentedSleep',
                '수면-22 / 수면-04 / 수면-01',
                const Color(0xFF0EA5E9),
              ),
              _subtypeBundleRow(
                'S3_RhythmResetMorning',
                '수면-11 / 수면-10 / 수면-24',
                const Color(0xFF0EA5E9),
              ),
              _subtypeBundleRow(
                'S4_DayNapRecovery',
                '수면-05 / 수면-14 / 수면-13',
                const Color(0xFF0EA5E9),
              ),
              _subtypeBundleRow(
                'S5_Habits',
                '수면-15 / 수면-08 / 수면-29',
                const Color(0xFF0EA5E9),
              ),
              const SizedBox(height: 4),
              _ruleSubTitle('MEDITATION (M1~M4)'),
              _subtypeBundleRow(
                'M1_QuickCalm',
                '명상-03 / 명상-01 / 명상-10',
                const Color(0xFF7C3AED),
              ),
              _subtypeBundleRow(
                'M2_BodyRelax',
                '명상-01 / 명상-05 / 명상-18',
                const Color(0xFF7C3AED),
              ),
              _subtypeBundleRow(
                'M3_EveningWindDown',
                '명상-06 / 명상-11 / 명상-27',
                const Color(0xFF7C3AED),
              ),
              _subtypeBundleRow(
                'M4_WalkMindful',
                '명상-23 / 명상-20 / 명상-28',
                const Color(0xFF7C3AED),
              ),
              const SizedBox(height: 4),
              _ruleSubTitle('EXERCISE (E1~E4)'),
              _subtypeBundleRow(
                'E1_IndoorWalkMorning',
                '운동-23 / 운동-07 / 운동-06',
                AppColors.primary,
              ),
              _subtypeBundleRow(
                'E2_ChairFriendly',
                '운동-02 / 운동-17 / 운동-19',
                AppColors.primary,
              ),
              _subtypeBundleRow(
                'E3_GentleStretchEvening',
                '운동-38 / 운동-05 / 운동-27',
                AppColors.primary,
              ),
              _subtypeBundleRow(
                'E4_BalanceCore',
                '운동-16 / 운동-14 / 운동-13',
                AppColors.primary,
              ),
              const SizedBox(height: 4),
              _ruleSubTitle('FOOD (F1~F4)'),
              _subtypeBundleRow(
                'F1_BalancedDay',
                '식단-01 / 식단-06 / 식단-11',
                const Color(0xFFEA580C),
              ),
              _subtypeBundleRow(
                'F2_WarmLightDinner',
                '식단-11 / 식단-12 / 식단-21',
                const Color(0xFFEA580C),
              ),
              _subtypeBundleRow(
                'F3_CampContinue',
                '식단-17 / 식단-40 / 식단-39',
                const Color(0xFFEA580C),
              ),
              _subtypeBundleRow(
                'F4_WeeklyPlan',
                '식단-38 / 식단-39 / 식단-28',
                const Color(0xFFEA580C),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              'F~H. UNKNOWN/중복 방지/Reason Code',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.help_outline,
              size: 16,
              color: Color(0xFFF59E0B),
            ),
            children: <Widget>[
              _ruleBullet(
                'UNKNOWN이 2개 이상이면 카테고리를 MEDITATION(M1_QuickCalm)으로 제한',
              ),
              _ruleBullet('상단 배너: "워치를 연결하면 더 정확히 추천할 수 있어요."'),
              _ruleBullet('최근 3일 Chip1 동일 ID 연속 선택 회피, 불가 시 중복 허용'),
              const SizedBox(height: 8),
              _ruleCodeBlock('''Reason Code:
R_SLEEP_WARN, R_RHYTHM_WARN, R_STRESS_WARN,
R_FATIGUE_WARN, R_ACTIVITY_WARN, R_DATA_UNKNOWN
R_TIME_MORNING, R_TIME_DAY, R_TIME_EVENING
R_GOAL_OVERRIDE_EXERCISE, R_GOAL_OVERRIDE_MEDITATION'''),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('I. UI 컴포넌트 ↔ 룰 연결', style: AppTypography.title15),
            leading: const Icon(
              Icons.monitor_outlined,
              size: 16,
              color: Color(0xFF0EA5E9),
            ),
            children: <Widget>[
              _ruleBullet('입력 칩(CMP/Chip/MetricState) → 수면/활동/피로/스트레스/리듬'),
              _ruleBullet('카테고리 탭(CMP/Tab/RecoCategory) → 오늘 추천 1개 배지'),
              _ruleBullet('검색어 칩(CMP/Chip/Query x3) → 짧게/대안/조금 더'),
              _ruleBullet('설명 시트(CMP/BottomSheet/WhyReco) → 왜 추천인지 + 상태칩 재노출'),
              _ruleBullet('결과 카드(CMP/Card/YouTubeResult) → 로딩/오류/빈결과 상태 포함'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-scenarios'),
              child: const Text('시나리오 문서'),
            ),
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-json'),
              child: const Text('JSON 문서'),
            ),
            OutlinedButton(
              onPressed: () =>
                  _showSimpleSheet(context, '룰 설명', '룰 기반 추천 선택 흐름을 설명합니다.'),
              child: const Text('설명 시트'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _ruleSubTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: AppTypography.body12.copyWith(
          color: const Color(0xFF6B7280),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _ruleBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 4,
            height: 4,
            margin: const EdgeInsets.only(top: 7),
            decoration: const BoxDecoration(
              color: Color(0xFF9CA3AF),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTypography.body13.copyWith(
                color: const Color(0xFF374151),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ruleCodeBlock(String code) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadii.r10),
      ),
      padding: const EdgeInsets.all(10),
      child: Text(
        code,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 11,
          height: 1.5,
          color: Color(0xFF374151),
        ),
      ),
    );
  }

  Widget _subtypeBundleRow(String subtype, String chips, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppRadii.r10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(999),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              child: Text(
                subtype,
                style: AppTypography.body11.copyWith(color: color),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                chips,
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LibraryAiRecoScenariosReplacementScreen extends StatefulWidget {
  const LibraryAiRecoScenariosReplacementScreen({super.key});

  @override
  State<LibraryAiRecoScenariosReplacementScreen> createState() =>
      _LibraryAiRecoScenariosReplacementScreenState();
}

class _LibraryAiRecoScenariosReplacementScreenState
    extends State<LibraryAiRecoScenariosReplacementScreen> {
  bool _loaded = false;
  String _filter = 'all';
  final Set<String> _expanded = <String>{};

  static const List<Map<String, Object>> _scenarios = <Map<String, Object>>[
    <String, Object>{
      'id': 'S01',
      'cat': 'sleep',
      'title': '수면 부족 + 저녁',
      'query': '수면 준비 호흡 5분',
      'why': '배터리가 덜 충전된 날이라 수면 준비를 우선합니다.',
      'reasons': <String>['R_SLEEP_WARN', 'R_TIME_EVENING'],
    },
    <String, Object>{
      'id': 'S02',
      'cat': 'sleep',
      'title': '수면 단절 + 저녁',
      'query': '잠이 안 올 때 4-4-6 호흡',
      'why': '잠이 끊긴 날은 숨-이완-루틴 순서가 도움이 됩니다.',
      'reasons': <String>['R_SLEEP_WARN', 'R_STRESS_WARN'],
    },
    <String, Object>{
      'id': 'S03',
      'cat': 'meditation',
      'title': '피로/스트레스 + 낮',
      'query': '바디스캔 명상 10분',
      'why': '피로가 높은 날은 몸 이완 중심 명상을 추천합니다.',
      'reasons': <String>['R_FATIGUE_WARN'],
    },
    <String, Object>{
      'id': 'S04',
      'cat': 'meditation',
      'title': '스트레스 상승 + 낮',
      'query': '3분 마음 진정 호흡',
      'why': '짧은 호흡으로 긴장을 먼저 낮춥니다.',
      'reasons': <String>['R_STRESS_WARN'],
    },
    <String, Object>{
      'id': 'S05',
      'cat': 'exercise',
      'title': '활동 저하 + 아침',
      'query': '아침 햇빛 스트레칭 5분',
      'why': '아침에는 가벼운 걷기/스트레칭이 적합합니다.',
      'reasons': <String>['R_ACTIVITY_WARN', 'R_TIME_MORNING'],
    },
    <String, Object>{
      'id': 'S06',
      'cat': 'exercise',
      'title': '활동 저하 + 의자 선호',
      'query': '의자 스트레칭 5분',
      'why': '자세 선호를 반영해 의자 동작을 우선합니다.',
      'reasons': <String>['R_ACTIVITY_WARN'],
    },
    <String, Object>{
      'id': 'S07',
      'cat': 'meditation',
      'title': '활동 저하 + 스트레스',
      'query': '걷기 명상 10분',
      'why': '움직이며 안정시키는 M4를 선택합니다.',
      'reasons': <String>['R_ACTIVITY_WARN', 'R_STRESS_WARN'],
    },
    <String, Object>{
      'id': 'S08',
      'cat': 'sleep',
      'title': '리듬 저하 + 아침',
      'query': '아침 햇빛 루틴 5분',
      'why': '아침 리셋으로 하루 리듬을 맞춥니다.',
      'reasons': <String>['R_RHYTHM_WARN', 'R_TIME_MORNING'],
    },
    <String, Object>{
      'id': 'S09',
      'cat': 'sleep',
      'title': '리듬 저하 + 저녁',
      'query': '저녁 스마트폰 줄이는 루틴',
      'why': '저녁 루틴으로 리듬 안정도를 높입니다.',
      'reasons': <String>['R_RHYTHM_WARN', 'R_TIME_EVENING'],
    },
    <String, Object>{
      'id': 'S10',
      'cat': 'sleep',
      'title': '수면 저하 + 아침',
      'query': '기상시간 만들기 팁',
      'why': '습관 교정형 S5를 적용합니다.',
      'reasons': <String>['R_SLEEP_WARN'],
    },
    <String, Object>{
      'id': 'S11',
      'cat': 'meditation',
      'title': '피로 높음',
      'query': '5분 호흡 명상',
      'why': '빠른 안정-이완 루틴을 반복 추천합니다.',
      'reasons': <String>['R_FATIGUE_WARN'],
    },
    <String, Object>{
      'id': 'S12',
      'cat': 'diet',
      'title': '전반 안정 + 낮',
      'query': '자연식 아침 레시피',
      'why': 'WARN이 없으면 식단 유지 루틴으로 분기합니다.',
      'reasons': <String>['R_TIME_DAY'],
    },
    <String, Object>{
      'id': 'S13',
      'cat': 'diet',
      'title': '전반 안정 + 저녁',
      'query': '속 편한 저녁 국 레시피',
      'why': '저녁 시간대 식단 서브타입(F2)을 적용합니다.',
      'reasons': <String>['R_TIME_EVENING'],
    },
    <String, Object>{
      'id': 'S14',
      'cat': 'diet',
      'title': '주간 계획 액션',
      'query': '일주일 식단 계획 세우기',
      'why': 'WEEKLY_PLAN 액션으로 F4를 강제합니다.',
      'reasons': <String>['R_TIME_DAY'],
    },
    <String, Object>{
      'id': 'S15',
      'cat': 'exercise',
      'title': '목표 override=운동',
      'query': '균형감각 운동 8분',
      'why': 'WARN 없을 때 목표 override를 허용합니다.',
      'reasons': <String>['R_GOAL_OVERRIDE_EXERCISE'],
    },
    <String, Object>{
      'id': 'S16',
      'cat': 'meditation',
      'title': '목표 override=명상',
      'query': '저녁 마음 정리 명상 10분',
      'why': 'WARN 없을 때 목표 override로 M3를 적용합니다.',
      'reasons': <String>['R_GOAL_OVERRIDE_MEDITATION'],
    },
    <String, Object>{
      'id': 'S17',
      'cat': 'meditation',
      'title': '데이터 UNKNOWN',
      'query': '3분 마음 진정 호흡',
      'why': 'UNKNOWN 2개 이상이면 안전 기본(M1)으로 제한합니다.',
      'reasons': <String>['R_DATA_UNKNOWN'],
    },
    <String, Object>{
      'id': 'S18',
      'cat': 'sleep',
      'title': '수면 저하 + 낮 회복',
      'query': '낮잠 가이드 15분',
      'why': '낮 회복형 S4를 우선 적용합니다.',
      'reasons': <String>['R_SLEEP_WARN', 'R_FATIGUE_WARN'],
    },
    <String, Object>{
      'id': 'S19',
      'cat': 'exercise',
      'title': '활동 저하 + 저녁',
      'query': '저녁 몸 풀기 스트레칭 10분',
      'why': '저녁 시간대 E3 서브타입을 선택합니다.',
      'reasons': <String>['R_ACTIVITY_WARN', 'R_TIME_EVENING'],
    },
    <String, Object>{
      'id': 'S20',
      'cat': 'meditation',
      'title': '스트레스 상승 + 저녁',
      'query': '잠들기 전 이완 명상 10분',
      'why': '저녁 스트레스는 M3 EveningWindDown으로 고정합니다.',
      'reasons': <String>['R_STRESS_WARN', 'R_TIME_EVENING'],
    },
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? filter = appState.readMemory(_libraryScenarioFilterKey);
    if (filter is String) {
      _filter = filter;
    }
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_libraryScenarioFilterKey, _filter);
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> filtered = _scenarios.where((
      Map<String, Object> s,
    ) {
      return _filter == 'all' || s['cat'] == _filter;
    }).toList();
    return _LibraryDocLayout(
      title: '14 · AI 추천 시나리오 20세트',
      subtitle: 'scenario cards/filter/run/why',
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:
                      const <String>[
                        'all',
                        'sleep',
                        'meditation',
                        'exercise',
                        'diet',
                      ].map((String cat) {
                        return Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: _LibraryScenarioFilterChip(category: cat),
                        );
                      }).toList(),
                ),
              ),
            ),
            Text(
              '${filtered.length}개',
              style: AppTypography.body12.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...filtered.map((Map<String, Object> scenario) {
          final String id = scenario['id']! as String;
          final String category = scenario['cat']! as String;
          final List<String> reasons = (scenario['reasons']! as List<Object>)
              .cast<String>();
          final bool opened = _expanded.contains(id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CardSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        id,
                        style: AppTypography.body12.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: _categoryColor(
                            category,
                          ).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        child: Text(
                          category,
                          style: AppTypography.body11.copyWith(
                            color: _categoryColor(category),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    scenario['title']! as String,
                    style: AppTypography.title15,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '추천 검색어: ${scenario['query']}',
                    style: AppTypography.body13,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: <Widget>[
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          '/daily/youtube-results?q=${Uri.encodeComponent(scenario['query']! as String)}',
                        ),
                        child: const Text('시나리오 실행'),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            if (opened) {
                              _expanded.remove(id);
                            } else {
                              _expanded.add(id);
                            }
                          });
                        },
                        child: const Text('왜 추천?'),
                      ),
                    ],
                  ),
                  if (opened) ...<Widget>[
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1E8),
                        borderRadius: BorderRadius.circular(AppRadii.r10),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            scenario['why']! as String,
                            style: AppTypography.body13.copyWith(
                              color: const Color(0xFF374151),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: reasons
                                .map(
                                  (String reason) => Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    child: Text(
                                      reason,
                                      style: AppTypography.body11.copyWith(
                                        color: const Color(0xFF9CA3AF),
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Color _categoryColor(String category) {
    return switch (category) {
      'sleep' => const Color(0xFF0EA5E9),
      'meditation' => const Color(0xFF7C3AED),
      'exercise' => AppColors.primary,
      _ => const Color(0xFFEA580C),
    };
  }
}

class _LibraryScenarioFilterChip extends StatefulWidget {
  const _LibraryScenarioFilterChip({required this.category});

  final String category;

  @override
  State<_LibraryScenarioFilterChip> createState() =>
      _LibraryScenarioFilterChipState();
}

class _LibraryScenarioFilterChipState
    extends State<_LibraryScenarioFilterChip> {
  @override
  Widget build(BuildContext context) {
    final _LibraryAiRecoScenariosReplacementScreenState? parent = context
        .findAncestorStateOfType<
          _LibraryAiRecoScenariosReplacementScreenState
        >();
    if (parent == null) {
      return const SizedBox.shrink();
    }
    final bool selected = parent._filter == widget.category;
    return ChoiceChip(
      label: Text(widget.category),
      selected: selected,
      onSelected: (_) {
        parent.setState(() => parent._filter = widget.category);
        parent._persist();
      },
    );
  }
}

class LibraryAiRecoReasonMappingReplacementScreen extends StatelessWidget {
  const LibraryAiRecoReasonMappingReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LibraryDocLayout(
      title: '15 · Reason→Subtype 매핑',
      subtitle: 'Reason 생성 → 서브타입 판정 if-else 매핑표',
      children: <Widget>[
        _CardSurface(
          child: Text(
            '원천 데이터 → Reason Code 생성 → 카테고리/서브타입 판정의 if-else 매핑표입니다. '
            '임상 기준이 아니라 UX 납득을 위한 초기 휴리스틱이며, 기기별 튜닝이 가능합니다.',
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            initiallyExpanded: true,
            title: Text('1. 입력 → 상태 정규화', style: AppTypography.title15),
            leading: const Icon(
              Icons.storage_outlined,
              size: 16,
              color: Color(0xFF0EA5E9),
            ),
            children: <Widget>[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: const <Widget>[
                  _StatusPill(label: 'GOOD', color: AppColors.primary),
                  _StatusPill(label: 'OK', color: Color(0xFFA16207)),
                  _StatusPill(label: 'WARN', color: Color(0xFFDC2626)),
                  _StatusPill(label: 'UNKNOWN', color: Color(0xFF6B7280)),
                ],
              ),
              const SizedBox(height: 8),
              _mappingBullet('대상 지표: 수면/활동/피로/스트레스/리듬 (5개)'),
              _mappingBullet('기준선(7일 평균)이 있으면 상대 비교를 우선 적용'),
              _mappingBullet('기준선이 없으면 완화된 절대 기준을 사용'),
              _mappingBullet('데이터가 없으면 UNKNOWN 처리 후 안전 기본 추천으로 제한'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('2. Reason Code 정의', style: AppTypography.title15),
            leading: const Icon(
              Icons.tag_outlined,
              size: 16,
              color: Color(0xFF7C3AED),
            ),
            children: <Widget>[
              _reasonGroup(
                'SleepIssue',
                const Color(0xFF0EA5E9),
                const <String>[
                  'RS_SLEEP_SHORT: 총 수면시간 부족',
                  'RS_SLEEP_FRAGMENTED: 각성/끊김 이슈',
                  'RS_SLEEP_IRREGULAR: 취침/기상 시각 규칙성 저하',
                  'RS_SLEEP_QUALITY_LOW: 깊은/렘 질 지표 저하',
                  'RS_SLEEP_UNKNOWN: 수면 데이터 부족',
                ],
              ),
              _reasonGroup('ActivityIssue', AppColors.primary, const <String>[
                'RS_ACTIVITY_LOW: 활동량 또는 활동시간 저하',
                'RS_ACTIVITY_UNKNOWN: 활동 데이터 없음',
              ]),
              _reasonGroup(
                'Fatigue/Stress/Rhythm',
                const Color(0xFFEA580C),
                const <String>[
                  'RS_FATIGUE_HIGH / RS_FATIGUE_UNKNOWN',
                  'RS_STRESS_HIGH / RS_STRESS_UNKNOWN',
                  'RS_RHYTHM_LOW / RS_RHYTHM_UNKNOWN',
                ],
              ),
              _reasonGroup(
                'Time/DataQuality',
                const Color(0xFF6B7280),
                const <String>[
                  'RS_TIME_MORNING / RS_TIME_DAY / RS_TIME_EVENING',
                  'RS_DATA_STALE / RS_DATA_PARTIAL',
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              '3. Reason 생성 규칙 (원천→코드)',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.memory_outlined,
              size: 16,
              color: Color(0xFFEA580C),
            ),
            children: <Widget>[
              _mappingCodeBlock('''Baseline 있는 경우:
RS_SLEEP_SHORT: sleep_total < baseline - 60
RS_SLEEP_FRAGMENTED: awakenings >= baseline + 2
RS_SLEEP_IRREGULAR: bedtime/waketime 편차 > 90분
RS_SLEEP_QUALITY_LOW: (deep+rem) < baseline - 30
RS_ACTIVITY_LOW: steps 또는 active_min < baseline * 0.6
RS_FATIGUE_HIGH, RS_STRESS_HIGH: score >= 70
RS_RHYTHM_LOW: score < baseline - 15 또는 score < 45'''),
              const SizedBox(height: 8),
              _mappingCodeBlock('''Baseline 없는 경우:
sleep < 360, awakenings >= 4, (deep+rem)<90
steps < 3500 또는 active<20 -> RS_ACTIVITY_LOW
fatigue/stress score >= 70 -> WARN
rhythm_score < 45 -> RS_RHYTHM_LOW'''),
              const SizedBox(height: 8),
              _mappingBullet('UNKNOWN 2개 이상이면 MEDITATION(M1_QuickCalm)으로 제한'),
              _mappingBullet('배너 문구: "워치를 연결하면 더 정확히 추천할 수 있어요."'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('4. 카테고리 선택 (오늘 추천 1개)', style: AppTypography.title15),
            leading: const Icon(
              Icons.flag_outlined,
              size: 16,
              color: Color(0xFFF59E0B),
            ),
            children: <Widget>[
              _mappingCodeBlock('''1) sleep==WARN || rhythm==WARN -> SLEEP
2) else if stress==WARN || fatigue==WARN -> MEDITATION
3) else if activity==WARN && fatigue!=WARN -> EXERCISE
4) else -> FOOD
5) goalOverride는 WARN 없는 날만 허용'''),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              '5. Reason → Subtype 매핑표 (if-else)',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.route_outlined,
              size: 16,
              color: AppColors.primary,
            ),
            children: <Widget>[
              _mappingSubBlock(
                'SLEEP',
                const Color(0xFF0EA5E9),
                '''if time==MORNING && (RS_RHYTHM_LOW || RS_SLEEP_IRREGULAR) -> S3
else if time==DAY && RS_FATIGUE_HIGH -> S4
else if RS_SLEEP_FRAGMENTED -> S2
else if time==EVENING -> S1
else if RS_SLEEP_IRREGULAR -> S5
else -> S1''',
              ),
              _mappingSubBlock(
                'MEDITATION',
                const Color(0xFF7C3AED),
                '''if time==EVENING && (RS_STRESS_HIGH || RS_FATIGUE_HIGH) -> M3
else if RS_FATIGUE_HIGH -> M2
else if RS_STRESS_HIGH && RS_ACTIVITY_LOW -> M4
else -> M1''',
              ),
              _mappingSubBlock(
                'EXERCISE',
                AppColors.primary,
                '''if goalOverride==EXERCISE && no_WARN -> E4
else if userPref.posture==CHAIR -> E2
else if time==EVENING -> E3
else -> E1''',
              ),
              _mappingSubBlock(
                'FOOD',
                const Color(0xFFEA580C),
                '''if userAction==CAMP_CONTINUE -> F3
else if userAction==WEEKLY_PLAN -> F4
else if time==EVENING -> F2
else -> F1''',
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(
              '6. Subtype → 번들 매핑 (칩 3개)',
              style: AppTypography.title15,
            ),
            leading: const Icon(
              Icons.table_rows_outlined,
              size: 16,
              color: Color(0xFF7C3AED),
            ),
            children: <Widget>[
              _bundleRow('S1_BedtimePrep', '수면-05 / 수면-03 / 수면-02'),
              _bundleRow('S2_FragmentedSleep', '수면-22 / 수면-04 / 수면-01'),
              _bundleRow('S3_RhythmResetMorning', '수면-11 / 수면-10 / 수면-24'),
              _bundleRow('S4_DayNapRecovery', '수면-05 / 수면-14 / 수면-13'),
              _bundleRow('S5_Habits', '수면-15 / 수면-08 / 수면-29'),
              _bundleRow('M1_QuickCalm', '명상-03 / 명상-01 / 명상-10'),
              _bundleRow('M2_BodyRelax', '명상-01 / 명상-05 / 명상-18'),
              _bundleRow('M3_EveningWindDown', '명상-06 / 명상-11 / 명상-27'),
              _bundleRow('M4_WalkMindful', '명상-23 / 명상-20 / 명상-28'),
              _bundleRow('E1_IndoorWalkMorning', '운동-23 / 운동-07 / 운동-06'),
              _bundleRow('E2_ChairFriendly', '운동-02 / 운동-17 / 운동-19'),
              _bundleRow('E3_GentleStretchEvening', '운동-38 / 운동-05 / 운동-27'),
              _bundleRow('E4_BalanceCore', '운동-16 / 운동-14 / 운동-13'),
              _bundleRow('F1_BalancedDay', '식단-01 / 식단-06 / 식단-11'),
              _bundleRow('F2_WarmLightDinner', '식단-11 / 식단-12 / 식단-21'),
              _bundleRow('F3_CampContinue', '식단-17 / 식단-40 / 식단-39'),
              _bundleRow('F4_WeeklyPlan', '식단-38 / 식단-39 / 식단-28'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _CardSurface(
          child: ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text('7. 대체(스왑) 규칙 (최소)', style: AppTypography.title15),
            leading: const Icon(
              Icons.swap_horiz_outlined,
              size: 16,
              color: Color(0xFF6B7280),
            ),
            children: <Widget>[
              _mappingBullet('영상 길이 선호 5~10분인 경우 Chip3(15분+)를 10~12분으로 교체 시도'),
              _mappingBullet('의자 선호는 운동 카테고리에서 E2_ChairFriendly로 강제'),
              _mappingBullet('번들은 고정하고 일부 칩만 교체해 안정성을 유지'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-pseudocode'),
              child: const Text('의사코드 문서'),
            ),
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-scenarios'),
              child: const Text('시나리오 문서'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _mappingBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 4,
            height: 4,
            margin: const EdgeInsets.only(top: 7),
            decoration: const BoxDecoration(
              color: Color(0xFF9CA3AF),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTypography.body13.copyWith(
                color: const Color(0xFF374151),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mappingCodeBlock(String code) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadii.r10),
      ),
      padding: const EdgeInsets.all(10),
      child: Text(
        code,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 11,
          height: 1.5,
          color: Color(0xFF374151),
        ),
      ),
    );
  }

  Widget _reasonGroup(String title, Color color, List<String> rows) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppRadii.r10),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: AppTypography.body12.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            ...rows.map(
              (String row) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  row,
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mappingSubBlock(String title, Color color, String code) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: AppTypography.body12.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          _mappingCodeBlock(code),
        ],
      ),
    );
  }

  Widget _bundleRow(String subtype, String chips) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(AppRadii.r10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 140,
              child: Text(
                subtype,
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF7C3AED),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Expanded(
              child: Text(
                chips,
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LibraryAiRecoPseudocodeReplacementScreen extends StatelessWidget {
  const LibraryAiRecoPseudocodeReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _LibraryDocLayout(
      title: '16 · 구현용 의사코드',
      subtitle: 'InputRaw/Baseline/UserPref + 4개 함수 블록',
      children: <Widget>[
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '개발자가 그대로 구현 가능한 의사코드입니다. '
                '실제 구현은 reco_engine 경로에서 동일 순서로 동작합니다.',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFF0E4B2E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '※ 임상 기준 아님. UX 납득을 위한 초기 휴리스틱이며 추세를 우선합니다.',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _codeCard(
          '데이터 구조 (InputRaw / Baseline / UserPref)',
          const Icon(
            Icons.storage_outlined,
            size: 16,
            color: Color(0xFF0EA5E9),
          ),
          '''interface InputRaw {
  sleep_total_min?: number
  deep_min?: number
  rem_min?: number
  awakenings_count?: number
  bedtime_ts?: number
  waketime_ts?: number
  steps?: number
  active_min?: number
  stress_score?: number
  fatigue_score?: number
  rhythm_score?: number
  last_sync_ts?: number
}
interface Baseline { recent_7d_avg_metrics }
interface UserPref { posture, goalOverride, duration }
type TimeOfDay = MORNING | DAY | EVENING
type UserAction = CAMP_CONTINUE | WEEKLY_PLAN | null''',
        ),
        const SizedBox(height: 8),
        _codeCard(
          '1) normalizeStatesAndReasons(raw, baseline)',
          const Icon(Icons.memory_outlined, size: 16, color: Color(0xFFEA580C)),
          '''function normalizeStatesAndReasons(raw, baseline):
  states = {sleep:OK, activity:OK, fatigue:OK, stress:OK, rhythm:OK}
  reasons = []
  if sleep missing -> UNKNOWN + RS_SLEEP_UNKNOWN
  else if baseline exists:
    if sleep < baseline - 60 -> RS_SLEEP_SHORT
    if awakenings >= baseline + 2 -> RS_SLEEP_FRAGMENTED
    if bedtime/waketime drift > 90min -> RS_SLEEP_IRREGULAR
    if deep+rem < baseline - 30 -> RS_SLEEP_QUALITY_LOW
  else:
    if sleep < 360 -> RS_SLEEP_SHORT
    if awakenings >= 4 -> RS_SLEEP_FRAGMENTED
  if steps/active missing -> RS_ACTIVITY_UNKNOWN
  else threshold compare -> RS_ACTIVITY_LOW
  if fatigue/stress >= 70 -> RS_FATIGUE_HIGH / RS_STRESS_HIGH
  if rhythm < baseline - 15 or <45 -> RS_RHYTHM_LOW
  if last_sync > 24h -> RS_DATA_STALE
  return { states, reasons }''',
        ),
        const SizedBox(height: 8),
        _codeCard(
          '2) chooseCategory(states, goalOverride)',
          const Icon(Icons.layers_outlined, size: 16, color: Color(0xFF7C3AED)),
          '''function chooseCategory(states, goalOverride):
  if UNKNOWN count >= 2:
    return MEDITATION // safety fallback
  if sleep==WARN or rhythm==WARN:
    return SLEEP
  if stress==WARN or fatigue==WARN:
    return MEDITATION
  if activity==WARN and fatigue!=WARN:
    return EXERCISE
  if no WARN and goalOverride in [EXERCISE, MEDITATION]:
    return goalOverride
  return FOOD''',
        ),
        const SizedBox(height: 8),
        _codeCard(
          '3) chooseSubtype(category, reasons, timeOfDay, userPref, userAction)',
          const Icon(
            Icons.account_tree_outlined,
            size: 16,
            color: AppColors.primary,
          ),
          '''function chooseSubtype(cat, reasons, time, pref, action):
  switch cat:
    SLEEP:
      if time==MORNING && (RS_RHYTHM_LOW || RS_SLEEP_IRREGULAR) -> S3
      else if time==DAY && RS_FATIGUE_HIGH -> S4
      else if RS_SLEEP_FRAGMENTED -> S2
      else if time==EVENING -> S1
      else if RS_SLEEP_IRREGULAR -> S5
      else -> S1
    MEDITATION:
      if time==EVENING && (RS_STRESS_HIGH || RS_FATIGUE_HIGH) -> M3
      else if RS_FATIGUE_HIGH -> M2
      else if RS_STRESS_HIGH && RS_ACTIVITY_LOW -> M4
      else -> M1
    EXERCISE:
      if no WARN && goalOverride==EXERCISE -> E4
      else if pref.posture==CHAIR -> E2
      else if time==EVENING -> E3
      else -> E1
    FOOD:
      if action==CAMP_CONTINUE -> F3
      else if action==WEEKLY_PLAN -> F4
      else if time==EVENING -> F2
      else -> F1''',
        ),
        const SizedBox(height: 8),
        _codeCard(
          '4) chooseBundle(subtype, userPref, history)',
          const Icon(
            Icons.dataset_outlined,
            size: 16,
            color: Color(0xFFEA580C),
          ),
          '''function chooseBundle(subtype, pref, history):
  bundle = SUBTYPE_BUNDLES[subtype] // chip1/2/3 template IDs
  if pref.duration == "5~10" and chip3 > 14min:
    chip3 = SWAP_TABLE[subtype] ?? chip3
  if pref.posture == CHAIR and subtype is EXERCISE:
    subtype = E2_ChairFriendly
  if history.last3days.chip1 includes bundle.chip1:
    try replace chip1 with alt candidate
  return bundle''',
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-scenarios'),
              child: const Text('시나리오 문서'),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(
                context,
                '/library/ai-reco-reason-mapping',
              ),
              child: const Text('Reason 매핑'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _codeCard(String title, Icon icon, String code) {
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              icon,
              const SizedBox(width: 6),
              Expanded(child: Text(title, style: AppTypography.title15)),
            ],
          ),
          const SizedBox(height: 8),
          _codeBlock(code),
        ],
      ),
    );
  }

  Widget _codeBlock(String code) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppRadii.r12),
      ),
      padding: const EdgeInsets.all(12),
      child: Text(
        code,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 11,
          height: 1.5,
          color: AppColors.foreground,
        ),
      ),
    );
  }
}

class LibraryAiRecoJsonReplacementScreen extends StatefulWidget {
  const LibraryAiRecoJsonReplacementScreen({super.key});

  @override
  State<LibraryAiRecoJsonReplacementScreen> createState() =>
      _LibraryAiRecoJsonReplacementScreenState();
}

class _LibraryAiRecoJsonReplacementScreenState
    extends State<LibraryAiRecoJsonReplacementScreen> {
  String? _copied;

  Future<void> _copy(String key, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    setState(() => _copied = key);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('JSON을 복사했어요.')));
  }

  @override
  Widget build(BuildContext context) {
    const String categoryRules = '''
{
  "category_rules": {
    "description": "first_match_wins, priority asc",
    "note": "임상 기준 아님(UX 휴리스틱), 튜닝 가능",
    "rules": [
      {
        "priority": 1,
        "condition": "sleep == WARN || rhythm == WARN",
        "category": "SLEEP",
        "why_template": "수면/리듬이 조금 들쑥날쑥해서, 오늘은 '배터리 충전'부터 도와줄게요."
      },
      {
        "priority": 2,
        "condition": "stress == WARN || fatigue == WARN",
        "category": "MEDITATION",
        "why_template": "스트레스/피로가 올라가 있어서, 오늘은 '긴장 풀기'부터 해보면 좋아요."
      },
      {
        "priority": 3,
        "condition": "activity == WARN && fatigue != WARN",
        "category": "EXERCISE",
        "why_template": "오늘 활동이 적어서, 가볍게 몸을 깨우는 움직임을 추천해요."
      },
      {
        "priority": 4,
        "condition": "default (all OK/GOOD)",
        "category": "FOOD",
        "why_template": "오늘은 전반적으로 안정적이라, 부담 없는 식사 아이디어로 리듬을 유지해볼까요?"
      }
    ],
    "goal_override": {
      "condition": "no WARN on any metric",
      "allowed_goals": ["EXERCISE", "MEDITATION"]
    },
    "unknown_fallback": {
      "condition": "UNKNOWN count >= 2",
      "category": "MEDITATION",
      "subtype": "M1_QuickCalm",
      "banner": "워치를 연결하면 더 정확히 추천할 수 있어요."
    }
  }
}
''';
    const String subtypeRules = '''
{
  "subtype_rules": {
    "SLEEP": [
      { "condition": "time==MORNING && (RS_RHYTHM_LOW || RS_SLEEP_IRREGULAR)", "subtype": "S3_RhythmResetMorning" },
      { "condition": "time==DAY && RS_FATIGUE_HIGH", "subtype": "S4_DayNapRecovery" },
      { "condition": "RS_SLEEP_FRAGMENTED", "subtype": "S2_FragmentedSleep" },
      { "condition": "time==EVENING", "subtype": "S1_BedtimePrep" },
      { "condition": "RS_SLEEP_IRREGULAR", "subtype": "S5_Habits" },
      { "condition": "default", "subtype": "S1_BedtimePrep" }
    ],
    "MEDITATION": [
      { "condition": "time==EVENING && (RS_STRESS_HIGH || RS_FATIGUE_HIGH)", "subtype": "M3_EveningWindDown" },
      { "condition": "RS_FATIGUE_HIGH", "subtype": "M2_BodyRelax" },
      { "condition": "RS_STRESS_HIGH && RS_ACTIVITY_LOW", "subtype": "M4_WalkMindful" },
      { "condition": "default", "subtype": "M1_QuickCalm" }
    ],
    "EXERCISE": [
      { "condition": "goalOverride==EXERCISE && no_WARN", "subtype": "E4_BalanceCore" },
      { "condition": "userPref.posture==CHAIR", "subtype": "E2_ChairFriendly" },
      { "condition": "time==EVENING", "subtype": "E3_GentleStretchEvening" },
      { "condition": "default", "subtype": "E1_IndoorWalkMorning" }
    ],
    "FOOD": [
      { "condition": "userAction==CAMP_CONTINUE", "subtype": "F3_CampContinue" },
      { "condition": "userAction==WEEKLY_PLAN", "subtype": "F4_WeeklyPlan" },
      { "condition": "time==EVENING", "subtype": "F2_WarmLightDinner" },
      { "condition": "default", "subtype": "F1_BalancedDay" }
    ]
  }
}
''';
    const String bundles = '''
{
  "bundles": {
    "S1_BedtimePrep":        { "chip1": "수면-05", "chip2": "수면-03", "chip3": "수면-02" },
    "S2_FragmentedSleep":    { "chip1": "수면-22", "chip2": "수면-04", "chip3": "수면-01" },
    "S3_RhythmResetMorning": { "chip1": "수면-11", "chip2": "수면-10", "chip3": "수면-24" },
    "S4_DayNapRecovery":     { "chip1": "수면-05", "chip2": "수면-14", "chip3": "수면-13" },
    "S5_Habits":             { "chip1": "수면-15", "chip2": "수면-08", "chip3": "수면-29" },
    "M1_QuickCalm":          { "chip1": "명상-03", "chip2": "명상-01", "chip3": "명상-10" },
    "M2_BodyRelax":          { "chip1": "명상-01", "chip2": "명상-05", "chip3": "명상-18" },
    "M3_EveningWindDown":    { "chip1": "명상-06", "chip2": "명상-11", "chip3": "명상-27" },
    "M4_WalkMindful":        { "chip1": "명상-23", "chip2": "명상-20", "chip3": "명상-28" },
    "E1_IndoorWalkMorning":  { "chip1": "운동-23", "chip2": "운동-07", "chip3": "운동-06" },
    "E2_ChairFriendly":      { "chip1": "운동-02", "chip2": "운동-17", "chip3": "운동-19" },
    "E3_GentleStretchEvening": { "chip1": "운동-38", "chip2": "운동-05", "chip3": "운동-27" },
    "E4_BalanceCore":        { "chip1": "운동-16", "chip2": "운동-14", "chip3": "운동-13" },
    "F1_BalancedDay":        { "chip1": "식단-01", "chip2": "식단-06", "chip3": "식단-11" },
    "F2_WarmLightDinner":    { "chip1": "식단-11", "chip2": "식단-12", "chip3": "식단-21" },
    "F3_CampContinue":       { "chip1": "식단-17", "chip2": "식단-40", "chip3": "식단-39" },
    "F4_WeeklyPlan":         { "chip1": "식단-38", "chip2": "식단-39", "chip3": "식단-28" }
  },
  "chip_slot_labels": {
    "chip1": "짧게 (5~10분, 초보/시니어/가벼움)",
    "chip2": "대안 (앉아서/누워서/걷기 등 다른 형태)",
    "chip3": "조금 더 (10~20분 또는 루틴형)"
  }
}
''';
    return _LibraryDocLayout(
      title: '17 · AI 추천 룰셋 (JSON)',
      subtitle: 'category_rules / subtype_rules / bundles',
      children: <Widget>[
        _CardSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'AI 추천 룰셋 (JSON) — 개발 복사용',
                style: AppTypography.title15.copyWith(
                  color: const Color(0xFF0E4B2E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'category_rules → subtype_rules → bundles 순서로 평가합니다. '
                'first_match_wins 원칙이며 임상 기준이 아닌 UX 휴리스틱입니다.',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(AppRadii.r10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Text(
            '의료행위(진단/치료/처방) 금지. "외부(YouTube)로 이동합니다."는 결과 화면에 항상 표기합니다.',
            style: AppTypography.body11.copyWith(
              color: const Color(0xFFDC2626),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _jsonBlock('category', '1. category_rules', categoryRules),
        const SizedBox(height: 8),
        _jsonBlock('subtype', '2. subtype_rules', subtypeRules),
        const SizedBox(height: 8),
        _jsonBlock('bundle', '3. bundles', bundles),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-rules'),
              child: const Text('룰 스펙'),
            ),
            OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/library/ai-reco-scenarios'),
              child: const Text('시나리오'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _jsonBlock(String key, String title, String value) {
    final bool copied = _copied == key;
    return _CardSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(title, style: AppTypography.title15)),
              OutlinedButton.icon(
                onPressed: () => _copy(key, value),
                icon: Icon(copied ? Icons.check : Icons.copy, size: 15),
                label: Text(copied ? '복사됨' : '복사'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                height: 1.5,
                color: AppColors.foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LibraryStateScreenCard extends StatelessWidget {
  const _LibraryStateScreenCard({
    required this.icon,
    required this.title,
    required this.description,
    this.subDescription,
    this.primaryCta,
    this.secondaryCta,
    this.variant = 'default',
  });

  final IconData icon;
  final String title;
  final String description;
  final String? subDescription;
  final String? primaryCta;
  final String? secondaryCta;
  final String variant;

  @override
  Widget build(BuildContext context) {
    final Color iconColor = switch (variant) {
      'error' => const Color(0xFFDC2626),
      'warning' => const Color(0xFFF59E0B),
      _ => AppColors.mutedForeground,
    };
    final Color ctaColor = switch (variant) {
      'offline' => const Color(0xFF374151),
      _ => AppColors.primary,
    };
    return _CardSurface(
      child: Column(
        children: <Widget>[
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(999),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 30, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(title, style: AppTypography.title16),
          const SizedBox(height: 6),
          Text(
            description,
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
            textAlign: TextAlign.center,
          ),
          if (subDescription != null) ...<Widget>[
            const SizedBox(height: 4),
            Text(
              subDescription!,
              style: AppTypography.body12.copyWith(
                color: const Color(0xFF9CA3AF),
              ),
              textAlign: TextAlign.center,
            ),
          ],
          if (primaryCta != null) ...<Widget>[
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                backgroundColor: ctaColor,
                foregroundColor: Colors.white,
              ),
              child: Text(primaryCta!),
            ),
          ],
          if (secondaryCta != null)
            TextButton(
              onPressed: () {},
              child: Text(
                secondaryCta!,
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

Widget _librarySpecNote(String text) {
  return Container(
    decoration: BoxDecoration(
      color: const Color(0xFFFFF1E8),
      borderRadius: BorderRadius.circular(AppRadii.r12),
    ),
    padding: const EdgeInsets.all(12),
    child: Text(
      '📐 스펙: $text',
      style: AppTypography.body12.copyWith(color: const Color(0xFFEA580C)),
    ),
  );
}

class _LibraryDocLayout extends StatelessWidget {
  const _LibraryDocLayout({
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/more'),
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(
                title,
                style: AppTypography.h2.copyWith(color: AppColors.foreground),
              ),
            ),
          ],
        ),
        Text(
          subtitle,
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

void _showSimpleSheet(BuildContext context, String title, String body) {
  showModalBottomSheet<void>(
    context: context,
    builder: (BuildContext context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: AppTypography.h2),
              const SizedBox(height: 8),
              Text(body),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('닫기'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void _showSimpleDialog(BuildContext context, String title, String body) {
  showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('닫기'),
          ),
        ],
      );
    },
  );
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTypography.body12.copyWith(color: AppColors.mutedForeground),
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({
    required this.label,
    required this.score,
    required this.color,
  });

  final String label;
  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(label, style: AppTypography.body13)),
              Text(
                '$score',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (score / 100).clamp(0, 1),
              minHeight: 8,
              backgroundColor: AppColors.muted,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTypography.body11.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
