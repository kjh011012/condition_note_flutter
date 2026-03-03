import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';

const String _reportTopSegmentKey = 'report.topSegment';
const String _reportViewKey = 'report.view';

class ReportFullReplacementScreen extends StatefulWidget {
  const ReportFullReplacementScreen({super.key});

  @override
  State<ReportFullReplacementScreen> createState() =>
      _ReportFullReplacementScreenState();
}

class _ReportFullReplacementScreenState
    extends State<ReportFullReplacementScreen> {
  bool _loaded = false;
  String _topSegment = 'camp';
  String _view = 'home';

  static const List<Map<String, Object>> _compareData = <Map<String, Object>>[
    <String, Object>{
      'label': '수면',
      'before': 5.8,
      'after': 6.9,
      'unit': '시간',
      'improved': true,
    },
    <String, Object>{
      'label': '스트레스',
      'before': 72,
      'after': 58,
      'unit': '점',
      'improved': true,
    },
    <String, Object>{
      'label': '활동',
      'before': 3200,
      'after': 5400,
      'unit': '걸음',
      'improved': true,
    },
    <String, Object>{
      'label': '마음 에너지',
      'before': 4,
      'after': 7,
      'unit': '/10',
      'improved': true,
    },
    <String, Object>{
      'label': '두뇌 컨디션',
      'before': 55,
      'after': 68,
      'unit': '/100',
      'improved': true,
    },
  ];

  static const List<Map<String, Object>> _weeklyData = <Map<String, Object>>[
    <String, Object>{'day': '월', 'sleep': 6.8, 'steps': 4200, 'stress': 55},
    <String, Object>{'day': '화', 'sleep': 7.1, 'steps': 5100, 'stress': 48},
    <String, Object>{'day': '수', 'sleep': 5.9, 'steps': 3800, 'stress': 62},
    <String, Object>{'day': '목', 'sleep': 6.5, 'steps': 4500, 'stress': 52},
    <String, Object>{'day': '금', 'sleep': 7.0, 'steps': 5800, 'stress': 45},
    <String, Object>{'day': '토', 'sleep': 7.5, 'steps': 6200, 'stress': 40},
    <String, Object>{'day': '일', 'sleep': 6.2, 'steps': 3500, 'stress': 58},
  ];

  static const List<Map<String, Object>> _monthlyData = <Map<String, Object>>[
    <String, Object>{'week': '1주', 'rhythm': 55},
    <String, Object>{'week': '2주', 'rhythm': 62},
    <String, Object>{'week': '3주', 'rhythm': 58},
    <String, Object>{'week': '4주', 'rhythm': 68},
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? segment = appState.readMemory(_reportTopSegmentKey);
    final Object? view = appState.readMemory(_reportViewKey);
    if (segment is String) _topSegment = segment;
    if (view is String) _view = view;
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_reportTopSegmentKey, _topSegment);
    appState.writeMemory(_reportViewKey, _view);
  }

  void _setSegment(String segment) {
    setState(() => _topSegment = segment);
    _persist();
  }

  void _setView(String view) {
    setState(() => _view = view);
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    if (_view == 'final') return _buildFinalView(context);
    if (_view == 'referral') return _buildReferralView(context);
    return _buildHomeView(context);
  }

  Widget _buildHomeView(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '리포트',
                style: AppTypography.h1.copyWith(color: AppColors.foreground),
              ),
              const SizedBox(height: 4),
              Text(
                '이 리포트는 의료 진단이 아니라, 생활 지표 변화와 권장 루틴을 안내합니다.',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(height: 12),
              _ReportSegmentControl(
                selected: _topSegment,
                onSelect: _setSegment,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: <Widget>[
              if (_topSegment == 'camp') ..._buildCampSegment(),
              if (_topSegment == 'weekly') ..._buildWeeklySegment(context),
              if (_topSegment == 'monthly') ..._buildMonthlySegment(context),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildCampSegment() {
    return <Widget>[
      _ReportSurface(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.r16),
          onTap: () {},
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.description_outlined,
                size: 22,
                color: Color(0xFFFF8A3D),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: const <Widget>[
                        Text('중간 리포트', style: AppTypography.h2),
                        SizedBox(width: 8),
                        _ReportStatusPill(
                          label: '작성 중',
                          color: Color(0xFFA16207),
                          background: Color(0xFFFEF3C7),
                          icon: Icons.warning_amber_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Day 2까지의 변화를 요약하고 있어요.',
                      style: AppTypography.body14.copyWith(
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
      const SizedBox(height: 10),
      _ReportSurface(
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.r16),
          onTap: () => _setView('final'),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.trending_up_rounded,
                size: 22,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: const <Widget>[
                        Text('최종 리포트', style: AppTypography.h2),
                        SizedBox(width: 8),
                        _ReportStatusPill(
                          label: '완성됨',
                          color: Color(0xFF15803D),
                          background: Color(0xFFDCFCE7),
                          icon: Icons.check_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '3박 4일 전후 비교와 다음 추천 루틴이 포함되어 있어요.',
                      style: AppTypography.body14.copyWith(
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
    ];
  }

  List<Widget> _buildWeeklySegment(BuildContext context) {
    final List<double> sleep = _weeklyData
        .map((Map<String, Object> row) => (row['sleep'] as num).toDouble())
        .toList();
    final List<double> stress = _weeklyData
        .map((Map<String, Object> row) => (row['stress'] as num).toDouble())
        .toList();
    final List<double> steps = _weeklyData
        .map((Map<String, Object> row) => (row['steps'] as num).toDouble())
        .toList();
    final List<String> dayLabels = _weeklyData
        .map((Map<String, Object> row) => row['day']! as String)
        .toList();

    return <Widget>[
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '이번 주 리듬 요약',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 2),
            Text(
              '2월 22일 ~ 2월 28일',
              style: AppTypography.body14.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: 12),
            _LineTrendChart(
              title: '수면 규칙성',
              values: sleep,
              labels: dayLabels,
              color: AppColors.primary,
              yTicks: const <double>[8, 6, 4],
              min: 4,
              max: 8,
            ),
            const SizedBox(height: 16),
            _BarTrendChart(
              title: '활동량 (걸음)',
              values: steps,
              labels: dayLabels,
              barColor: const Color(0xFFDCEDE6),
              yTicks: const <double>[8000, 4000, 0],
              min: 0,
              max: 8000,
            ),
            const SizedBox(height: 16),
            _LineTrendChart(
              title: '스트레스/피로 추세',
              values: stress,
              labels: dayLabels,
              color: const Color(0xFFF59E0B),
              yTicks: const <double>[70, 50, 30],
              min: 30,
              max: 70,
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '이번 주 가장 도움이 된 활동',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 10),
            ...const <String>[
              '가벼운 산책 20분 (3회 완료)',
              '호흡 명상 10분 (5회 완료)',
              '스트레칭 8분 (4회 완료)',
            ].asMap().entries.map((MapEntry<int, String> e) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 20,
                      height: 20,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${e.key + 1}',
                        style: AppTypography.body11.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        e.value,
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
      const SizedBox(height: 10),
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '다음 주 한 가지 목표',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(46),
                  elevation: 0,
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('수면 규칙성 유지 (11시 전 취침)'),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: () => Navigator.pushNamed(context, '/daily/weekly-insight'),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(44),
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        iconAlignment: IconAlignment.end,
        icon: const Icon(Icons.chevron_right_rounded, size: 16),
        label: const Text('주간 인사이트 자세히 보기'),
      ),
      const SizedBox(height: 12),
      const _CampCtaBanner(),
    ];
  }

  List<Widget> _buildMonthlySegment(BuildContext context) {
    final List<double> rhythm = _monthlyData
        .map((Map<String, Object> row) => (row['rhythm'] as num).toDouble())
        .toList();
    final List<String> labels = _monthlyData
        .map((Map<String, Object> row) => row['week']! as String)
        .toList();

    return <Widget>[
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '2월 리듬 요약',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 2),
            Text(
              '월간 추세',
              style: AppTypography.body14.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: 8),
            _BarTrendChart(
              title: '',
              values: rhythm,
              labels: labels,
              barColor: AppColors.primary,
              yTicks: const <double>[100, 50, 25, 0],
              min: 0,
              max: 100,
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '리듬 안정도가 55에서 68로 개선되었어요. 수면 규칙성과 걷기 습관이 가장 큰 기여를 했어요.',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF0E4B2E),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '좋아진 점',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 10),
            ...const <String>[
              '수면 규칙성이 향상되었어요',
              '주간 활동량이 꾸준히 유지되고 있어요',
              '스트레스 지수가 전반적으로 낮아졌어요',
            ].map((String line) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '✔ $line',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),
            Text(
              '유지할 점',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 10),
            ...const <String>[
              '아침 산책 습관을 이어가 보세요',
              '저녁 명상을 꾸준히 하면 도움이 될 수 있어요',
            ].map((String line) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '· $line',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      const SizedBox(height: 10),
      _ReportSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '다음 달 추천 루틴',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
            const SizedBox(height: 12),
            ...const <Map<String, String>>[
              <String, String>{'time': '아침', 'activity': '스트레칭 10분 + 산책 15분'},
              <String, String>{'time': '낮', 'activity': '두뇌 놀이 5분'},
              <String, String>{'time': '저녁', 'activity': '호흡 명상 10분'},
            ].map((Map<String, String> row) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
                ),
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      width: 36,
                      child: Text(
                        row['time']!,
                        style: AppTypography.body14.copyWith(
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
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: () => ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('월간 리포트 PDF 공유를 준비합니다.'))),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(44),
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(Icons.share_outlined, size: 16),
        label: const Text('PDF로 공유'),
      ),
      const SizedBox(height: 12),
      const _CampCtaBanner(),
    ];
  }

  Widget _buildFinalView(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Text(
            '최종 리포트',
            style: AppTypography.h1.copyWith(color: AppColors.foreground),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '이 리포트는 의료 진단이 아니라, 캠프 기간 동안의 생활 지표 변화와 권장 루틴을 안내합니다.',
                  style: AppTypography.body13.copyWith(
                    color: const Color(0xFFEA580C),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _ReportSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '총평',
                      style: AppTypography.h2.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '3박 4일 캠프 동안 수면과 활동 지표가 개선되었어요. 스트레스는 줄었고, 마음 에너지가 올라갔어요. 꾸준히 유지하면 더 큰 변화를 느낄 수 있어요.',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              ..._compareData.map((Map<String, Object> row) {
                final String label = row['label']! as String;
                final double before = (row['before'] as num).toDouble();
                final double after = (row['after'] as num).toDouble();
                final String unit = row['unit']! as String;
                final bool improved = row['improved'] == true;
                final double max = before > after ? before : after;
                final double beforeRatio = max <= 0 ? 0 : before / max;
                final double afterRatio = max <= 0 ? 0 : after / max;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ReportSurface(
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                label,
                                style: AppTypography.h2.copyWith(
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                            Icon(
                              improved
                                  ? Icons.north_east_rounded
                                  : Icons.south_east_rounded,
                              size: 14,
                              color: improved
                                  ? const Color(0xFF22C55E)
                                  : const Color(0xFFF97316),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '개선',
                              style: AppTypography.body12.copyWith(
                                color: improved
                                    ? const Color(0xFF22C55E)
                                    : const Color(0xFFF97316),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Column(
                                children: <Widget>[
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      height: 8,
                                      width: 280 * beforeRatio,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEEF1F4),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      height: 8,
                                      width: 280 * afterRatio,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Text(
                                  '전: ${_formatValue(before)}$unit',
                                  style: AppTypography.body14.copyWith(
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                Text(
                                  '후: ${_formatValue(after)}$unit',
                                  style: AppTypography.h2.copyWith(
                                    color: AppColors.foreground,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),
              _ReportSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: const <Widget>[
                        Text('현재 분기', style: AppTypography.h2),
                        SizedBox(width: 8),
                        _ReportStatusPill(
                          label: '주의 필요',
                          color: Color(0xFFA16207),
                          background: Color(0xFFFEF3C7),
                          icon: Icons.warning_amber_rounded,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '지금은 생활 루틴을 조금 더 다듬어보면 좋아요.',
                      style: AppTypography.body14.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _ReportSurface(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '다음 2주 추천 루틴',
                      style: AppTypography.h2.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...const <Map<String, String>>[
                      <String, String>{
                        'time': '아침',
                        'activity': '10분 스트레칭 + 산책',
                      },
                      <String, String>{
                        'time': '낮',
                        'activity': '두뇌 놀이 5분 + 공동체 활동',
                      },
                      <String, String>{
                        'time': '저녁',
                        'activity': '명상 10분 + 감사일기',
                      },
                    ].map((Map<String, String> r) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFEEF1F4)),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 36,
                              child: Text(
                                r['time']!,
                                style: AppTypography.body14.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                r['activity']!,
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
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('PDF 저장을 시작합니다.')),
                  ),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('PDF로 저장'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('보호자 공유를 준비합니다.')),
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.share_outlined, size: 16),
                  label: const Text('보호자에게 공유'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _setView('referral'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(44),
                    elevation: 0,
                    backgroundColor: const Color(0xFFFFF1E8),
                    foregroundColor: AppColors.accent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('연계 기관 안내'),
                ),
              ),
              const SizedBox(height: 6),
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
            color: AppColors.secondary,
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
        const SizedBox(height: 10),
        ...centers.map((Map<String, Object> center) {
          final List<String> prep = (center['prep']! as List<Object>)
              .cast<String>();
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ReportSurface(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.apartment_rounded,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          center['name']! as String,
                          style: AppTypography.title16.copyWith(
                            color: AppColors.foreground,
                          ),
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
                  const SizedBox(height: 8),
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
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _showCallDialog(
                        context,
                        '${center['name']} 연결',
                        center['phone']! as String,
                      ),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(44),
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.primary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('전화하기 ${center['phone']}'),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        _ReportSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '긴급 도움',
                style: AppTypography.title16.copyWith(
                  color: const Color(0xFF991B1B),
                ),
              ),
              const SizedBox(height: 8),
              ...const <String>[
                '자살예방상담 109',
                '정신건강상담 1577-0199',
                '치매상담콜 1899-9988',
              ].map((String line) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    line,
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () => _setView('home'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: const Text('리포트로 돌아가기'),
        ),
      ],
    );
  }

  Future<void> _showCallDialog(
    BuildContext context,
    String title,
    String phone,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text('$phone 으로 연결할까요?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('취소'),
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

  String _formatValue(double value) {
    if (value == value.roundToDouble()) return value.toStringAsFixed(0);
    return value.toStringAsFixed(1);
  }
}

class _ReportSegmentControl extends StatelessWidget {
  const _ReportSegmentControl({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEEF1F4),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: <Widget>[
          _segmentButton('camp', '캠프 리포트'),
          const SizedBox(width: 4),
          _segmentButton('weekly', '주간 리듬'),
          const SizedBox(width: 4),
          _segmentButton('monthly', '월간 리듬'),
        ],
      ),
    );
  }

  Widget _segmentButton(String key, String label) {
    final bool isSelected = selected == key;
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => onSelect(key),
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: isSelected && key != 'camp'
                  ? Border.all(color: AppColors.primary, width: 2)
                  : null,
              boxShadow: isSelected ? AppShadows.card : const <BoxShadow>[],
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: AppTypography.title15.copyWith(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.mutedForeground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReportSurface extends StatelessWidget {
  const _ReportSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}

class _ReportStatusPill extends StatelessWidget {
  const _ReportStatusPill({
    required this.label,
    required this.color,
    required this.background,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 2),
          ],
          Text(
            label,
            style: AppTypography.body12.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _LineTrendChart extends StatelessWidget {
  const _LineTrendChart({
    required this.title,
    required this.values,
    required this.labels,
    required this.color,
    required this.yTicks,
    required this.min,
    required this.max,
  });

  final String title;
  final List<double> values;
  final List<String> labels;
  final Color color;
  final List<double> yTicks;
  final double min;
  final double max;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (title.isNotEmpty)
          Text(
            title,
            style: AppTypography.title15.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
        const SizedBox(height: 8),
        SizedBox(
          height: 150,
          child: Row(
            children: <Widget>[
              SizedBox(
                width: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: yTicks
                      .map(
                        (double tick) => Text(
                          tick.toStringAsFixed(0),
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  children: <Widget>[
                    Expanded(
                      child: CustomPaint(
                        painter: _LineChartPainter(
                          values: values,
                          color: color,
                          min: min,
                          max: max,
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: labels
                          .map(
                            (String label) => Expanded(
                              child: Text(
                                label,
                                textAlign: TextAlign.center,
                                style: AppTypography.body12.copyWith(
                                  color: AppColors.mutedForeground,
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
          ),
        ),
      ],
    );
  }
}

class _BarTrendChart extends StatelessWidget {
  const _BarTrendChart({
    required this.title,
    required this.values,
    required this.labels,
    required this.barColor,
    required this.yTicks,
    required this.min,
    required this.max,
  });

  final String title;
  final List<double> values;
  final List<String> labels;
  final Color barColor;
  final List<double> yTicks;
  final double min;
  final double max;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (title.isNotEmpty)
          Text(
            title,
            style: AppTypography.title15.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
        const SizedBox(height: 8),
        SizedBox(
          height: 150,
          child: Row(
            children: <Widget>[
              SizedBox(
                width: 34,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: yTicks
                      .map(
                        (double tick) => Text(
                          tick.toStringAsFixed(0),
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  children: <Widget>[
                    Expanded(
                      child: CustomPaint(
                        painter: _BarChartPainter(
                          values: values,
                          color: barColor,
                          min: min,
                          max: max,
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: labels
                          .map(
                            (String label) => Expanded(
                              child: Text(
                                label,
                                textAlign: TextAlign.center,
                                style: AppTypography.body12.copyWith(
                                  color: AppColors.mutedForeground,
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
          ),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  _LineChartPainter({
    required this.values,
    required this.color,
    required this.min,
    required this.max,
  });

  final List<double> values;
  final Color color;
  final double min;
  final double max;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final Paint gridPaint = Paint()
      ..color = const Color(0xFFEEF1F4)
      ..strokeWidth = 1;

    for (int i = 0; i < 3; i++) {
      final double y = i * size.height / 2;
      _drawDashedLine(canvas, Offset(0, y), Offset(size.width, y), gridPaint);
    }

    for (int i = 0; i < values.length; i++) {
      final double x = values.length == 1
          ? 0
          : i * size.width / (values.length - 1);
      _drawDashedLine(canvas, Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    final Path path = Path();
    final List<Offset> points = <Offset>[];
    for (int i = 0; i < values.length; i++) {
      final double x = values.length == 1
          ? size.width / 2
          : i * size.width / (values.length - 1);
      final double ratio = ((values[i] - min) / (max - min)).clamp(0.0, 1.0);
      final double y = size.height - (size.height * ratio);
      final Offset point = Offset(x, y);
      points.add(point);
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }

    final Paint linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    canvas.drawPath(path, linePaint);

    final Paint dotPaint = Paint()..color = color;
    for (final Offset p in points) {
      canvas.drawCircle(p, 3.0, dotPaint);
    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dashWidth = 3;
    const double dashSpace = 3;
    final double distance = (end - start).distance;
    final Offset direction = (end - start) / distance;
    double drawn = 0;
    while (drawn < distance) {
      final Offset from = start + direction * drawn;
      final double dashEnd = (drawn + dashWidth).clamp(0, distance);
      final Offset to = start + direction * dashEnd;
      canvas.drawLine(from, to, paint);
      drawn += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.color != color ||
        oldDelegate.min != min ||
        oldDelegate.max != max;
  }
}

class _BarChartPainter extends CustomPainter {
  _BarChartPainter({
    required this.values,
    required this.color,
    required this.min,
    required this.max,
  });

  final List<double> values;
  final Color color;
  final double min;
  final double max;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;

    final Paint gridPaint = Paint()
      ..color = const Color(0xFFEEF1F4)
      ..strokeWidth = 1;
    for (int i = 0; i < 3; i++) {
      final double y = i * size.height / 2;
      _drawDashedLine(canvas, Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final double cellWidth = size.width / values.length;
    final double barWidth = cellWidth * 0.56;
    final Paint barPaint = Paint()..color = color;

    for (int i = 0; i < values.length; i++) {
      final double ratio = ((values[i] - min) / (max - min)).clamp(0.0, 1.0);
      final double barHeight = size.height * ratio;
      final Rect rect = Rect.fromLTWH(
        (i * cellWidth) + ((cellWidth - barWidth) / 2),
        size.height - barHeight,
        barWidth,
        barHeight,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(6)),
        barPaint,
      );
    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dashWidth = 3;
    const double dashSpace = 3;
    final double distance = (end - start).distance;
    final Offset direction = (end - start) / distance;
    double drawn = 0;
    while (drawn < distance) {
      final Offset from = start + direction * drawn;
      final double dashEnd = (drawn + dashWidth).clamp(0, distance);
      final Offset to = start + direction * dashEnd;
      canvas.drawLine(from, to, paint);
      drawn += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.color != color ||
        oldDelegate.min != min ||
        oldDelegate.max != max;
  }
}

class _CampCtaBanner extends StatelessWidget {
  const _CampCtaBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: <Color>[Color(0xFFE8F5EE), Color(0xFFFFF1E8)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.park_outlined,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '리듬 리셋이 필요하신가요?',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '2~4일 캠프로 빠르게 리듬을 되돌려요',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/camp'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(90, 40),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              children: const <Widget>[
                Text('둘러보기'),
                SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
