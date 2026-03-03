import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/typography.dart';

class CheckHubExactReplacementScreen extends StatelessWidget {
  const CheckHubExactReplacementScreen({super.key});

  static const List<_CheckHubItem> _items = <_CheckHubItem>[
    _CheckHubItem(
      id: 'stress',
      title: '측정 (기기/워치)',
      desc: '혈압, 스트레스, 자율신경 점검',
      time: '현장 기기 연동',
      path: '/check/stress',
      icon: Icons.medical_services_outlined,
      color: Color(0xFFFF8A3D),
      bg: Color(0xFFFFF1E8),
    ),
    _CheckHubItem(
      id: 'mind',
      title: '마음 체크',
      desc: '기분, 불안, 의욕 간단 체크',
      time: '약 2분',
      path: '/check/mind',
      icon: Icons.favorite_border_rounded,
      color: Color(0xFF1B7A4B),
      bg: Color(0xFFE8F5EE),
    ),
    _CheckHubItem(
      id: 'brain',
      title: '두뇌 놀이',
      desc: '기억, 집중, 반응 놀이형 체크',
      time: '약 5분',
      path: '/check/brain',
      icon: Icons.psychology_alt_outlined,
      color: Color(0xFF7C3AED),
      bg: Color(0xFFF3E8FF),
    ),
    _CheckHubItem(
      id: 'play',
      title: '두뇌·마음 놀이체크',
      desc: '진행자와 함께하는 카드 놀이 점검',
      time: '약 15분',
      path: '/check/play',
      icon: Icons.extension_outlined,
      color: Color(0xFF0EA5E9),
      bg: Color(0xFFE0F2FE),
    ),
    _CheckHubItem(
      id: 'recommend',
      title: '오늘 추천',
      desc: '운동 · 명상 · 식단 추천 보기',
      time: '일상 루틴',
      path: '/check/recommend',
      icon: Icons.auto_awesome_outlined,
      color: Color(0xFFFF8A3D),
      bg: Color(0xFFFFF1E8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const Set<String> completed = <String>{'stress'};
    const int totalItems = 4;
    const int completedCount = 1;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '오늘 체크',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: const LinearProgressIndicator(
                  minHeight: 8,
                  value: completedCount / totalItems,
                  backgroundColor: Color(0xFFEEF1F4),
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              '$totalItems개 중 $completedCount개 완료',
              style: AppTypography.body13.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            _RoundedInfoBadge(
              label: '위치 연결됨',
              icon: Icons.location_on_outlined,
              fg: Color(0xFF1B7A4B),
              bg: Color(0xFFE8F5EE),
            ),
            _RoundedInfoBadge(
              label: '현장기기 대기',
              icon: Icons.wifi_tethering_outlined,
              fg: Color(0xFFEA580C),
              bg: Color(0xFFFFF1E8),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ..._items.map(((_CheckHubItem item) {
          final bool isDone = completed.contains(item.id);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _SurfaceCard(
              onTap: () => Navigator.pushNamed(context, item.path),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: item.bg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(item.icon, color: item.color, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                item.title,
                                style: AppTypography.title16.copyWith(
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                            if (isDone)
                              _StatusPill(
                                label: '완료',
                                color: const Color(0xFF15803D),
                                background: const Color(0xFFDCFCE7),
                              ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.desc,
                          style: AppTypography.body13.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          item.time,
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFFD1D5DB),
                    size: 22,
                  ),
                ],
              ),
            ),
          );
        })),
      ],
    );
  }
}

class StressResultExactReplacementScreen extends StatefulWidget {
  const StressResultExactReplacementScreen({super.key});

  @override
  State<StressResultExactReplacementScreen> createState() =>
      _StressResultExactReplacementScreenState();
}

class _StressResultExactReplacementScreenState
    extends State<StressResultExactReplacementScreen> {
  bool coldHands = false;
  bool moved = false;
  bool qualitySubmitted = false;

  String get _reliability {
    if (coldHands && moved) return '낮음';
    if (coldHands || moved) return '보통';
    return '높음';
  }

  @override
  Widget build(BuildContext context) {
    final List<_StressMetric> metrics = <_StressMetric>[
      const _StressMetric(
        label: '혈압',
        value: '128/82',
        unit: 'mmHg',
        statusLabel: '주의 필요',
        statusFg: Color(0xFFA16207),
        statusBg: Color(0xFFFEF3C7),
        note: '살짝 높은 편이에요',
      ),
      const _StressMetric(
        label: '신체 스트레스',
        value: '58',
        unit: '점',
        statusLabel: '주의 필요',
        statusFg: Color(0xFFA16207),
        statusBg: Color(0xFFFEF3C7),
        note: '몸이 조금 긴장해 있어요',
      ),
      const _StressMetric(
        label: '정신 스트레스',
        value: '65',
        unit: '점',
        statusLabel: '주의 필요',
        statusFg: Color(0xFFA16207),
        statusBg: Color(0xFFFEF3C7),
        note: '마음에 부담이 있을 수 있어요',
      ),
      const _StressMetric(
        label: '피로도',
        value: '72',
        unit: '점',
        statusLabel: '연계 권장',
        statusFg: Color(0xFFEA580C),
        statusBg: Color(0xFFFFEDD5),
        note: '배터리 40% 수준이에요',
      ),
      const _StressMetric(
        label: '자율신경(HRV)',
        value: '45',
        unit: 'ms',
        statusLabel: '주의 필요',
        statusFg: Color(0xFFA16207),
        statusBg: Color(0xFFFEF3C7),
        note: '핸들이 살짝 흔들려요',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        _PageHeader(
          title: '스트레스 측정 결과',
          onBack: () => Navigator.pushNamed(context, '/check'),
        ),
        const SizedBox(height: 12),
        _SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    '오늘의 스트레스',
                    style: AppTypography.title16.copyWith(
                      color: AppColors.foreground,
                    ),
                  ),
                  const Spacer(),
                  const _StatusPill(
                    label: '주의 필요',
                    color: Color(0xFFA16207),
                    background: Color(0xFFFEF3C7),
                    icon: Icons.warning_amber_rounded,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '기준선 대비 +12% 상승했어요',
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              if (qualitySubmitted) ...<Widget>[
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 14,
                      color: Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '측정 신뢰도: $_reliability',
                      style: AppTypography.body12.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (!qualitySubmitted)
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.shield_outlined,
                      color: Color(0xFF6B7280),
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '측정 신뢰도 확인',
                      style: AppTypography.title15.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '정확한 결과를 위해 측정 환경을 확인해 주세요.',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 10),
                _ToggleQuestionTile(
                  title: '손이 차가웠나요?',
                  subtitle: '혈류에 영향을 줄 수 있어요',
                  checked: coldHands,
                  onTap: () => setState(() => coldHands = !coldHands),
                ),
                const SizedBox(height: 8),
                _ToggleQuestionTile(
                  title: '측정 중 움직였나요?',
                  subtitle: '움직임은 센서에 영향을 줄 수 있어요',
                  checked: moved,
                  onTap: () => setState(() => moved = !moved),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => setState(() => qualitySubmitted = true),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('확인 완료'),
                  ),
                ),
              ],
            ),
          ),
        if (!qualitySubmitted) const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: metrics.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            mainAxisExtent: 164,
          ),
          itemBuilder: (BuildContext context, int index) {
            final _StressMetric metric = metrics[index];
            return _SurfaceCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    metric.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          metric.value,
                          style: AppTypography.h2.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 3),
                          child: Text(
                            metric.unit,
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  _StatusPill(
                    label: metric.statusLabel,
                    color: metric.statusFg,
                    background: metric.statusBg,
                    icon: metric.statusLabel.contains('주의')
                        ? Icons.warning_amber_rounded
                        : Icons.east_rounded,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    metric.note,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body12.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        _SurfaceCard(
          onTap: () => _showWhySheet(context),
          child: Row(
            children: <Widget>[
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Icon(
                  Icons.help_outline_rounded,
                  color: Color(0xFFFF8A3D),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '왜 이렇게 나왔나요?',
                      style: AppTypography.title16.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '수면 -> 회복 -> 스트레스 연결 흐름 보기',
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFFD1D5DB),
                size: 22,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '오늘 추천',
                style: AppTypography.title16.copyWith(
                  color: AppColors.foreground,
                ),
              ),
              const SizedBox(height: 10),
              _greenGhostAction(
                context,
                '10분 호흡 명상 (YouTube)',
                external: true,
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(height: 8),
              _greenGhostAction(
                context,
                '가벼운 스트레칭 (YouTube)',
                external: true,
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(height: 8),
              _greenGhostAction(context, '낮잠 가이드 20분'),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          '이 결과는 현장 기기 측정 값이며, 의료 진단이 아닙니다.\n필요 시 가까운 의료기관과 상담하세요.',
          textAlign: TextAlign.center,
          style: AppTypography.body12.copyWith(color: const Color(0xFF9CA3AF)),
        ),
      ],
    );
  }

  void _showWhySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext modalContext) {
        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            shrinkWrap: true,
            children: <Widget>[
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Text(
                '왜 이렇게 나왔나요?',
                style: AppTypography.h2.copyWith(color: AppColors.foreground),
              ),
              const SizedBox(height: 8),
              Text(
                '수면 부족 -> 회복 부족 -> 피로 누적 -> 스트레스 증가 -> 자율신경 영향',
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(12),
                child: Text(
                  '몸은 자동차와 비슷해요. 수면은 충전, 활동은 주행입니다. 충전이 부족하면 피로가 빨리 쌓이고 긴장이 커질 수 있어요.',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _greenGhostAction(
                modalContext,
                '10분 호흡 명상 (YouTube)',
                external: true,
                onTap: () {
                  Navigator.pop(modalContext);
                  Navigator.pushNamed(context, '/daily/youtube-query');
                },
              ),
              const SizedBox(height: 8),
              _greenGhostAction(
                modalContext,
                '20분 숲길 산책 시작',
                onTap: () {
                  Navigator.pop(modalContext);
                  Navigator.pushNamed(context, '/daily/plan');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class MindCheckExactReplacementScreen extends StatefulWidget {
  const MindCheckExactReplacementScreen({super.key});

  @override
  State<MindCheckExactReplacementScreen> createState() =>
      _MindCheckExactReplacementScreenState();
}

enum _MindStep { slider, result }

class _MindCheckExactReplacementScreenState
    extends State<MindCheckExactReplacementScreen> {
  _MindStep step = _MindStep.slider;
  int mood = 6;
  int anxiety = 3;
  int motivation = 7;

  bool get _showCrisisHelp => anxiety >= 8 || mood <= 2;

  _MindEnergy get _energy {
    final double avg = (mood + (10 - anxiety) + motivation) / 3;
    if (avg >= 7) {
      return const _MindEnergy(
        label: '좋음',
        statusFg: Color(0xFF15803D),
        statusBg: Color(0xFFDCFCE7),
        metaphor: '마음 배터리가 넉넉해요. 오늘 하루도 여유 있게 보낼 수 있어요.',
      );
    }
    if (avg >= 4) {
      return const _MindEnergy(
        label: '보통',
        statusFg: Color(0xFFA16207),
        statusBg: Color(0xFFFEF3C7),
        metaphor: '마음 배터리가 절반 정도예요. 가벼운 활동으로 충전해 보세요.',
      );
    }
    return const _MindEnergy(
      label: '낮음',
      statusFg: Color(0xFFEA580C),
      statusBg: Color(0xFFFFEDD5),
      metaphor: '마음 배터리가 낮아요. 쉬어가는 시간이 필요할 수 있어요.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final _MindEnergy energy = _energy;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        _PageHeader(
          title: '마음 체크',
          onBack: () => Navigator.pushNamed(context, '/check'),
        ),
        const SizedBox(height: 12),
        if (step == _MindStep.slider) ...<Widget>[
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.favorite_border_rounded,
                      color: Color(0xFF1B7A4B),
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '오늘의 마음 상태',
                      style: AppTypography.title16.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '느낌 그대로 편하게 골라주세요. 정답은 없어요.',
                  style: AppTypography.body13.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 16),
                _MindSliderRow(
                  emoji: '😊',
                  label: '기분',
                  value: mood,
                  leftLabel: '매우 안 좋음',
                  rightLabel: '매우 좋음',
                  onChanged: (double value) =>
                      setState(() => mood = value.round()),
                ),
                const SizedBox(height: 14),
                _MindSliderRow(
                  emoji: '😟',
                  label: '불안·걱정',
                  value: anxiety,
                  leftLabel: '전혀 없음',
                  rightLabel: '매우 심함',
                  onChanged: (double value) =>
                      setState(() => anxiety = value.round()),
                ),
                const SizedBox(height: 14),
                _MindSliderRow(
                  emoji: '💪',
                  label: '의욕·활력',
                  value: motivation,
                  leftLabel: '전혀 없음',
                  rightLabel: '매우 높음',
                  onChanged: (double value) =>
                      setState(() => motivation = value.round()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => step = _MindStep.result),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('저장하기'),
            ),
          ),
        ] else ...<Widget>[
          if (_showCrisisHelp) ...<Widget>[
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                border: Border.all(color: const Color(0xFFFECACA)),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.favorite_border_rounded,
                        size: 18,
                        color: Color(0xFFEF4444),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '필요하면 도움을 받을 수 있어요',
                        style: AppTypography.title15.copyWith(
                          color: const Color(0xFF991B1B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '마음이 힘든 시기는 누구에게나 올 수 있어요. 전문 상담원과 대화하면 마음이 조금 가벼워질 수 있어요.',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF7F1D1D),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _emergencyAction('24시간 마음 도움 109', () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('109 연결을 준비합니다.')),
                    );
                  }),
                  const SizedBox(height: 8),
                  _emergencyAction('정신건강 상담 1577-0199', () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('1577-0199 연결을 준비합니다.')),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.favorite_border_rounded,
                      size: 16,
                      color: Color(0xFF1B7A4B),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '마음 에너지',
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    Text(
                      energy.label,
                      style: AppTypography.h1.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(width: 10),
                    _StatusPill(
                      label: '주의 필요',
                      color: energy.statusFg,
                      background: energy.statusBg,
                      icon: Icons.warning_amber_rounded,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1E8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Icon(
                        Icons.auto_awesome_outlined,
                        size: 14,
                        color: Color(0xFFFF8A3D),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          energy.metaphor,
                          style: AppTypography.body13.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _mindMini('😊', '기분', mood, _trendLabel(mood, 5)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _mindMini(
                        '😟',
                        '불안·걱정',
                        anxiety,
                        _trendLabel(10 - anxiety, 6),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _mindMini(
                        '💪',
                        '의욕·활력',
                        motivation,
                        _trendLabel(motivation, 7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '오늘 추천 활동',
                  style: AppTypography.title16.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 10),
                _greenGhostAction(context, '가벼운 산책 20분'),
                const SizedBox(height: 8),
                _greenGhostAction(context, '좋아하는 사람과 대화'),
                const SizedBox(height: 8),
                _greenGhostAction(
                  context,
                  '저녁 명상 10분 (YouTube)',
                  external: true,
                  onTap: () =>
                      Navigator.pushNamed(context, '/daily/youtube-query'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: () => setState(() => step = _MindStep.slider),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    foregroundColor: AppColors.mutedForeground,
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('다시 체크하기'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/check'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('체크 화면으로'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '이 체크는 의료 진단이 아니라, 정서 활력 변화를 확인하기 위한 생활 점검이에요.',
            textAlign: TextAlign.center,
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ],
    );
  }

  Widget _emergencyAction(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          alignment: Alignment.centerLeft,
          minimumSize: const Size.fromHeight(46),
          foregroundColor: const Color(0xFFDC2626),
          side: const BorderSide(color: Color(0xFFFECACA)),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.phone_in_talk_outlined, size: 16),
        label: Text(text),
      ),
    );
  }

  Widget _mindMini(String emoji, String label, int value, String trend) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Column(
        children: <Widget>[
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 2),
          RichText(
            text: TextSpan(
              text: '$value',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
              children: <TextSpan>[
                TextSpan(
                  text: '/10',
                  style: AppTypography.body13.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            trend,
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }

  String _trendLabel(int value, int baseline) {
    final int diff = value - baseline;
    if (diff > 1) return '↑ +$diff';
    if (diff < -1) return '↓ $diff';
    return '— 유지';
  }
}

class BrainCheckExactReplacementScreen extends StatefulWidget {
  const BrainCheckExactReplacementScreen({super.key});

  @override
  State<BrainCheckExactReplacementScreen> createState() =>
      _BrainCheckExactReplacementScreenState();
}

class _BrainCheckExactReplacementScreenState
    extends State<BrainCheckExactReplacementScreen> {
  bool showResult = false;

  static const List<_BrainGame> _games = <_BrainGame>[
    _BrainGame('같은 그림 찾기', '기억', '🃏', Color(0xFF22C55E)),
    _BrainGame('색-단어 반응', '집중', '🎨', Color(0xFF0EA5E9)),
    _BrainGame('순서 맞추기', '반응', '🔢', Color(0xFFF59E0B)),
    _BrainGame('길 찾기', '순서·계획', '🗺️', Color(0xFF7C3AED)),
  ];

  static const List<_AreaScore> _areas = <_AreaScore>[
    _AreaScore('기억', 72, 75, Color(0xFF22C55E)),
    _AreaScore('집중', 58, 62, Color(0xFF0EA5E9)),
    _AreaScore('반응', 78, 74, Color(0xFFF59E0B)),
    _AreaScore('순서·계획', 60, 68, Color(0xFF7C3AED)),
  ];

  int get _total =>
      (_areas.fold<int>(0, (int sum, _AreaScore a) => sum + a.score) /
              _areas.length)
          .round();

  int get _avg =>
      (_areas.fold<int>(0, (int sum, _AreaScore a) => sum + a.avg) /
              _areas.length)
          .round();

  @override
  Widget build(BuildContext context) {
    final int diff = _total - _avg;
    final _Condition condition = _conditionFor(_total);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        _PageHeader(
          title: '두뇌 놀이',
          onBack: () => Navigator.pushNamed(context, '/check'),
        ),
        const SizedBox(height: 12),
        if (!showResult) ...<Widget>[
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.psychology_alt_outlined,
                      size: 20,
                      color: Color(0xFF7C3AED),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '오늘의 두뇌 놀이',
                      style: AppTypography.title16.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '약 5분 소요 · 4가지 미니 게임',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '진단이 아닌, 두뇌 컨디션을 놀이로 확인해요',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _games.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 112,
            ),
            itemBuilder: (BuildContext context, int index) {
              final _BrainGame game = _games[index];
              return _SurfaceCard(
                onTap: () => setState(() => showResult = true),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(game.emoji, style: const TextStyle(fontSize: 28)),
                    const SizedBox(height: 4),
                    Text(
                      game.name,
                      style: AppTypography.title15.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    Text(
                      game.area,
                      style: AppTypography.body12.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => showResult = true),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: const Color(0xFF7C3AED),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('전체 놀이 시작'),
            ),
          ),
        ] else ...<Widget>[
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.psychology_alt_outlined,
                      size: 16,
                      color: Color(0xFF7C3AED),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '두뇌 컨디션',
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Row(
                  children: <Widget>[
                    Text(
                      condition.label,
                      style: AppTypography.h1.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(width: 10),
                    _StatusPill(
                      label: condition.label,
                      color: condition.fg,
                      background: condition.bg,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Text(
                      '최근 7일 평균 대비',
                      style: AppTypography.body12.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      diff > 0
                          ? Icons.trending_up_rounded
                          : diff < 0
                          ? Icons.trending_down_rounded
                          : Icons.remove_rounded,
                      size: 14,
                      color: diff > 0
                          ? const Color(0xFF22C55E)
                          : diff < 0
                          ? const Color(0xFFF59E0B)
                          : const Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      diff > 0
                          ? '+$diff점'
                          : diff < 0
                          ? '$diff점'
                          : '유지',
                      style: AppTypography.body13.copyWith(
                        color: diff > 0
                            ? const Color(0xFF22C55E)
                            : diff < 0
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 10,
                    value: _total / 100,
                    backgroundColor: const Color(0xFFEEF1F4),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF7C3AED),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: <Widget>[
                    Text(
                      '0',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '오늘 $_total점 / 7일 평균 $_avg점',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '100',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E8),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Icon(
                  Icons.auto_awesome_outlined,
                  size: 14,
                  color: Color(0xFFFF8A3D),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    condition.label == '좋음'
                        ? '두뇌 엔진이 잘 돌아가고 있어요. 오늘은 새로운 것을 배우기 좋은 날이에요.'
                        : condition.label == '보통'
                        ? '두뇌 엔진이 보통 속도로 돌아가고 있어요. 가벼운 워밍업이 도움이 될 수 있어요.'
                        : '두뇌 엔진이 아직 시동 걸기 전이에요. 가벼운 놀이나 산책으로 워밍업해 보세요.',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '영역별 컨디션',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 8),
                ..._areas.map(((_AreaScore area) {
                  final int d = area.score - area.avg;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                area.label,
                                style: AppTypography.body13.copyWith(
                                  color: AppColors.foreground,
                                ),
                              ),
                            ),
                            Text(
                              '${area.score}',
                              style: AppTypography.body13.copyWith(
                                color: AppColors.foreground,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '(7일 평균 ${area.avg})',
                              style: AppTypography.body10.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Icon(
                              d > 0
                                  ? Icons.trending_up_rounded
                                  : d < 0
                                  ? Icons.trending_down_rounded
                                  : Icons.remove_rounded,
                              size: 11,
                              color: d > 0
                                  ? const Color(0xFF22C55E)
                                  : d < 0
                                  ? const Color(0xFFF59E0B)
                                  : const Color(0xFF9CA3AF),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            minHeight: 8,
                            value: area.score / 100,
                            backgroundColor: const Color(0xFFEEF1F4),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              area.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                })),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.apartment_rounded,
                      size: 16,
                      color: Color(0xFF7C3AED),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '참고 안내',
                      style: AppTypography.title15.copyWith(
                        color: const Color(0xFF5B21B6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '두뇌 컨디션이 지속적으로 하락하는 경우, 치매안심센터에서 조기 선별검사를 받아볼 수 있어요.',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '이 놀이 결과가 치매를 의미하지는 않아요. 추가 상담이나 안내가 필요할 때 참고해 주세요.',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('1899-9988 연결을 준비합니다.'),
                              ),
                            ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(42),
                          foregroundColor: const Color(0xFF7C3AED),
                          side: const BorderSide(color: Color(0xFFD8B4FE)),
                        ),
                        icon: const Icon(Icons.phone_outlined, size: 14),
                        label: const Text('1899-9988'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('가까운 센터 안내를 준비합니다.'),
                              ),
                            ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(42),
                          foregroundColor: const Color(0xFF7C3AED),
                          side: const BorderSide(color: Color(0xFFD8B4FE)),
                        ),
                        icon: const Icon(
                          Icons.location_city_outlined,
                          size: 14,
                        ),
                        label: const Text('가까운 센터'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '오늘 추천',
                  style: AppTypography.title16.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 10),
                _greenGhostAction(
                  context,
                  '두뇌 워밍업 1회 더',
                  onTap: () {
                    setState(() => showResult = false);
                  },
                ),
                const SizedBox(height: 8),
                _greenGhostAction(
                  context,
                  '숲길 산책 20분',
                  onTap: () => Navigator.pushNamed(context, '/daily/plan'),
                ),
                const SizedBox(height: 8),
                _greenGhostAction(
                  context,
                  '10분 명상 (YouTube)',
                  external: true,
                  onTap: () =>
                      Navigator.pushNamed(context, '/daily/youtube-query'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() => showResult = false),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: const Color(0xFF7C3AED),
                side: const BorderSide(color: Color(0xFF7C3AED)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('다시 놀이하기'),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '이 결과는 의료 진단이 아닙니다. 변화 추세를 보기 위한 생활 점검이에요.',
            textAlign: TextAlign.center,
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ],
    );
  }

  _Condition _conditionFor(int score) {
    if (score >= 75) {
      return const _Condition(
        label: '좋음',
        fg: Color(0xFF15803D),
        bg: Color(0xFFDCFCE7),
      );
    }
    if (score >= 55) {
      return const _Condition(
        label: '보통',
        fg: Color(0xFFA16207),
        bg: Color(0xFFFEF3C7),
      );
    }
    return const _Condition(
      label: '워밍업 필요',
      fg: Color(0xFFEA580C),
      bg: Color(0xFFFFEDD5),
    );
  }
}

class PlayCheckExactReplacementScreen extends StatefulWidget {
  const PlayCheckExactReplacementScreen({super.key});

  @override
  State<PlayCheckExactReplacementScreen> createState() =>
      _PlayCheckExactReplacementScreenState();
}

enum _PlayStep { intro, qr, input, result, plan }

class _PlayCheckExactReplacementScreenState
    extends State<PlayCheckExactReplacementScreen> {
  _PlayStep step = _PlayStep.intro;
  int memory = 7;
  int attention = 6;
  int flexibility = 7;
  int consistency = 8;
  int mood = 7;
  int energy = 6;

  static const List<_AreaScore> _brainAreas = <_AreaScore>[
    _AreaScore('기억 (Memory)', 72, 70, Color(0xFF22C55E)),
    _AreaScore('집중 (Attention)', 58, 64, Color(0xFF0EA5E9)),
    _AreaScore('전환 (Flexibility)', 65, 62, Color(0xFFF59E0B)),
    _AreaScore('일관성 (Consistency)', 76, 72, Color(0xFF7C3AED)),
  ];

  static const List<_AreaScore> _emotionAreas = <_AreaScore>[
    _AreaScore('동기 (Motivation)', 78, 74, Color(0xFF22C55E)),
    _AreaScore('지속 (Persistence)', 72, 70, Color(0xFF0EA5E9)),
    _AreaScore('속도 (Speed)', 68, 72, Color(0xFFF59E0B)),
    _AreaScore('리듬 (Rhythm)', 80, 76, Color(0xFF1B7A4B)),
  ];

  int get _brainTotal =>
      (_brainAreas.fold<int>(0, (int s, _AreaScore a) => s + a.score) /
              _brainAreas.length)
          .round();
  int get _emotionTotal =>
      (_emotionAreas.fold<int>(0, (int s, _AreaScore a) => s + a.score) /
              _emotionAreas.length)
          .round();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: <Widget>[
        _PageHeader(
          title: '두뇌·마음 놀이체크',
          onBack: () => Navigator.pushNamed(context, '/check'),
        ),
        const SizedBox(height: 12),
        if (step == _PlayStep.intro) ...<Widget>[
          Text(
            '진단이 아니라, 오늘 컨디션을 놀이로 확인해요.',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 10),
          _playIntroTile(
            icon: Icons.psychology_alt_outlined,
            title: '두뇌',
            desc: '기억 · 집중 · 전환 · 일관성',
            color: const Color(0xFF7C3AED),
            bg: const Color(0xFFF3E8FF),
          ),
          const SizedBox(height: 8),
          _playIntroTile(
            icon: Icons.favorite_border_rounded,
            title: '마음',
            desc: '동기 · 지속 · 속도 · 리듬',
            color: const Color(0xFF1B7A4B),
            bg: const Color(0xFFE8F5EE),
          ),
          const SizedBox(height: 8),
          _playIntroTile(
            icon: Icons.auto_awesome_outlined,
            title: '맞춤 활동',
            desc: '결과 기반 오늘 + 캠프 추천',
            color: const Color(0xFFFF8A3D),
            bg: const Color(0xFFFFF1E8),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => step = _PlayStep.qr),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('진행자와 시작하기'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() => step = _PlayStep.input),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('코디네이터 직접 입력'),
            ),
          ),
        ] else if (step == _PlayStep.qr) ...<Widget>[
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppShadows.emphasis,
              ),
              child: const Icon(Icons.qr_code_2_rounded, size: 140),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '이 화면을 진행자에게 보여주세요',
            textAlign: TextAlign.center,
            style: AppTypography.title16.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: 4),
          Text(
            '참가자 ID: KYS-***42',
            textAlign: TextAlign.center,
            style: AppTypography.body13.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => setState(() => step = _PlayStep.result),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('결과 확인하기'),
            ),
          ),
        ] else if (step == _PlayStep.input) ...<Widget>[
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.extension_outlined,
                      color: Color(0xFFFF8A3D),
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '점수 빠른 입력',
                      style: AppTypography.title16.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '관찰 결과를 1~10 Stepper로 입력 (30초 이내 완료)',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 12),
                _playStepper(
                  '🃏 기억',
                  memory,
                  (int v) => setState(() => memory = v),
                ),
                _playStepper(
                  '🎨 집중',
                  attention,
                  (int v) => setState(() => attention = v),
                ),
                _playStepper(
                  '🔢 전환',
                  flexibility,
                  (int v) => setState(() => flexibility = v),
                ),
                _playStepper(
                  '🗺️ 일관성',
                  consistency,
                  (int v) => setState(() => consistency = v),
                ),
                const SizedBox(height: 10),
                Divider(color: const Color(0xFFEEF1F4), height: 1),
                const SizedBox(height: 10),
                _playStepper(
                  '😊 정서 활력',
                  mood,
                  (int v) => setState(() => mood = v),
                ),
                _playStepper(
                  '💪 참여 에너지',
                  energy,
                  (int v) => setState(() => energy = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => setState(() => step = _PlayStep.result),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.check_rounded, size: 18),
              label: const Text('입력 완료 · 결과 보기'),
            ),
          ),
        ] else if (step == _PlayStep.result) ...<Widget>[
          Text(
            '오늘의 두뇌·마음 컨디션',
            style: AppTypography.h2.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: _scoreCard(
                  icon: Icons.psychology_alt_outlined,
                  title: '두뇌 컨디션',
                  score: _brainTotal,
                  color: const Color(0xFF7C3AED),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _scoreCard(
                  icon: Icons.favorite_border_rounded,
                  title: '정서 활력',
                  score: _emotionTotal,
                  color: const Color(0xFF1B7A4B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '두뇌 영역 분해',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 8),
                ..._brainAreas.map(_areaBar),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '정서 영역 분해',
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                const SizedBox(height: 8),
                ..._emotionAreas.map(_areaBar),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E8),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Icon(
                      Icons.auto_awesome_outlined,
                      size: 16,
                      color: Color(0xFFFF8A3D),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '컨디션 해설',
                      style: AppTypography.title15.copyWith(
                        color: const Color(0xFFEA580C),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '수면이 짧아 집중 게임이 어려웠을 수 있어요. 전환 속도는 보통 수준이지만, 휴식 후 개선될 수 있어요. 정서 리듬은 안정적이에요.',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '오늘 바로 시작',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFFFF8A3D),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => step = _PlayStep.plan),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.chevron_right_rounded, size: 18),
                    label: const Text('숲길 산책 20분'),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '캠프 기간 추천',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF7C3AED),
                  ),
                ),
                const SizedBox(height: 6),
                _recommendReason('두뇌(기억) 놀이 5분', '기억 게임에서 혼동이 있어 반복 놀이가 도움돼요.'),
                const SizedBox(height: 6),
                _recommendReason('공동체 프로그램 참여', '사회적 교류가 정서 활력에 긍정적이에요.'),
                const SizedBox(height: 6),
                _recommendReason(
                  '저녁 수면 루틴 (명상 10분)',
                  '수면 부족이 집중력에 영향을 줄 수 있어요.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _greenGhostAction(
            context,
            '10분 호흡 명상 (YouTube)',
            external: true,
            onTap: () => Navigator.pushNamed(context, '/daily/youtube-query'),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() => step = _PlayStep.intro),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: const Color(0xFF7C3AED),
                side: const BorderSide(color: Color(0xFFD8B4FE)),
              ),
              child: const Text('두뇌 워밍업 1회 더'),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '이 결과는 의료 진단이 아닙니다. 변화 추세를 보기 위한 생활 점검입니다.',
            textAlign: TextAlign.center,
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ] else ...<Widget>[
          Text(
            '맞춤 예방 활동',
            style: AppTypography.h2.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: 10),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '오늘 바로 할 것',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFFFF8A3D),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/daily/plan'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('숲길 산책 20분 시작'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _planItem('두뇌(기억) 놀이 5분', '기억 게임에서 혼동이 있어 반복 놀이가 도움돼요.'),
                const SizedBox(height: 8),
                _planItem('공동체 프로그램 참여', '사회적 교류가 정서 활력에 긍정적이에요.'),
                const SizedBox(height: 8),
                _planItem('저녁 수면 루틴 (명상 10분)', '수면 부족이 집중력에 영향을 줄 수 있어요.'),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/check'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('체크 화면으로 돌아가기'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _playIntroTile({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
    required Color bg,
  }) {
    return _SurfaceCard(
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: AppTypography.title15.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                Text(
                  desc,
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _playStepper(String label, int value, ValueChanged<int> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              label,
              style: AppTypography.body13.copyWith(color: AppColors.foreground),
            ),
          ),
          IconButton(
            onPressed: value > 1 ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove_circle_outline_rounded),
            color: AppColors.mutedForeground,
          ),
          SizedBox(
            width: 24,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: AppTypography.title16.copyWith(color: AppColors.primary),
            ),
          ),
          IconButton(
            onPressed: value < 10 ? () => onChanged(value + 1) : null,
            icon: const Icon(Icons.add_circle_outline_rounded),
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _scoreCard({
    required IconData icon,
    required String title,
    required int score,
    required Color color,
  }) {
    final _Condition condition = score >= 75
        ? const _Condition(
            label: '좋음',
            fg: Color(0xFF15803D),
            bg: Color(0xFFDCFCE7),
          )
        : score >= 55
        ? const _Condition(
            label: '보통',
            fg: Color(0xFFA16207),
            bg: Color(0xFFFEF3C7),
          )
        : const _Condition(
            label: '워밍업 필요',
            fg: Color(0xFFEA580C),
            bg: Color(0xFFFFEDD5),
          );
    return _SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Text(
                title,
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              text: '$score',
              style: AppTypography.h1.copyWith(color: color),
              children: <TextSpan>[
                TextSpan(
                  text: '/100',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          _StatusPill(
            label: condition.label,
            color: condition.fg,
            background: condition.bg,
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: score / 100,
              backgroundColor: const Color(0xFFEEF1F4),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _areaBar(_AreaScore area) {
    final int diff = area.score - area.avg;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  area.label,
                  style: AppTypography.body12.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
              ),
              Text(
                '${area.score}',
                style: AppTypography.body12.copyWith(
                  color: AppColors.foreground,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '(7일 ${area.avg})',
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                diff > 0
                    ? Icons.trending_up_rounded
                    : diff < 0
                    ? Icons.trending_down_rounded
                    : Icons.remove_rounded,
                size: 10,
                color: diff > 0
                    ? const Color(0xFF22C55E)
                    : diff < 0
                    ? const Color(0xFFF59E0B)
                    : const Color(0xFF9CA3AF),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 8,
              value: area.score / 100,
              backgroundColor: const Color(0xFFEEF1F4),
              valueColor: AlwaysStoppedAnimation<Color>(area.color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _recommendReason(String title, String reason) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: AppTypography.body14.copyWith(color: AppColors.foreground),
          ),
          const SizedBox(height: 2),
          Text(
            reason,
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }

  Widget _planItem(String title, String reason) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: AppTypography.body14.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 2),
        Text(
          reason,
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
      ],
    );
  }
}

class TodayRecommendExactReplacementScreen extends StatefulWidget {
  const TodayRecommendExactReplacementScreen({super.key});

  @override
  State<TodayRecommendExactReplacementScreen> createState() =>
      _TodayRecommendExactReplacementScreenState();
}

class _TodayRecommendExactReplacementScreenState
    extends State<TodayRecommendExactReplacementScreen> {
  String section = 'body';

  static const List<_RecoCardData> _bodyRecs = <_RecoCardData>[
    _RecoCardData(
      title: '시니어 아침 스트레칭',
      reason: '수면이 짧았을 때 가벼운 스트레칭이 활력에 도움이 될 수 있어요',
      intensity: '가벼움',
      duration: '8분',
      category: '운동',
      primaryPick: true,
    ),
    _RecoCardData(
      title: '의자 체조 가이드',
      reason: '앉아서 할 수 있는 간단한 체조예요',
      intensity: '가벼움',
      duration: '10분',
      category: '체조',
    ),
    _RecoCardData(
      title: '걷기 운동 20분 가이드',
      reason: '규칙적인 걷기는 리듬 안정에 도움이 될 수 있어요',
      intensity: '보통',
      duration: '20분',
      category: '산책',
    ),
  ];

  static const List<_RecoCardData> _mindRecs = <_RecoCardData>[
    _RecoCardData(
      title: '호흡 명상 가이드',
      reason: '스트레스가 높을 때 호흡에 집중하면 마음이 안정될 수 있어요',
      intensity: '가벼움',
      duration: '10분',
      category: '명상',
      primaryPick: true,
    ),
    _RecoCardData(
      title: '점진적 근육 이완',
      reason: '몸의 긴장을 하나씩 풀어주는 이완법이에요',
      intensity: '가벼움',
      duration: '15분',
    ),
    _RecoCardData(
      title: '잠자리 명상',
      reason: '수면 전 마음을 가라앉히는 데 도움이 될 수 있어요',
      intensity: '가벼움',
      duration: '8분',
    ),
  ];

  static const List<_MealData> _meals = <_MealData>[
    _MealData(
      type: '아침',
      title: '따뜻한 오트밀 & 제철 과일',
      point: '따뜻한 식사로 하루를 시작해요',
      ingredients: <String>['오트밀', '바나나', '꿀', '견과류'],
      youtube: true,
    ),
    _MealData(
      type: '점심',
      title: '현미밥 & 된장찌개 정식',
      point: '소화에 좋은 가벼운 한식이에요',
      ingredients: <String>['현미', '두부', '된장', '계절 나물'],
      youtube: false,
    ),
    _MealData(
      type: '저녁',
      title: '수면에 좋은 가벼운 저녁',
      point: '트립토판이 풍부한 식사가 수면에 도움될 수 있어요',
      ingredients: <String>['닭가슴살', '고구마', '브로콜리'],
      youtube: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<_RecoCardData> recoList = section == 'body'
        ? _bodyRecs
        : _mindRecs;
    final String sectionDesc = switch (section) {
      'body' => '운동 · 체조 · 스트레칭',
      'mind' => '명상 · 호흡 · 이완',
      _ => '오늘의 식사 아이디어',
    };
    final String query = switch (section) {
      'body' => '시니어 스트레칭 5분',
      'mind' => '10분 호흡 명상',
      _ => '수면에 좋은 저녁 레시피',
    };
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            children: <Widget>[
              _PageHeader(
                title: '오늘의 추천',
                onBack: () => Navigator.pushNamed(context, '/check'),
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  _sectionTab('body', '몸', Icons.fitness_center_outlined),
                  const SizedBox(width: 8),
                  _sectionTab('mind', '마음', Icons.air_rounded),
                  const SizedBox(width: 8),
                  _sectionTab('food', '식단', Icons.restaurant_outlined),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                sectionDesc,
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 10),
              if (section != 'food') ...<Widget>[
                ...recoList.map(
                  ((_RecoCardData rec) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _recommendationCard(context, rec),
                  )),
                ),
              ] else ...<Widget>[
                ..._meals.map(
                  ((_MealData meal) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _mealCard(context, meal),
                  )),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5EE),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    '캠프에서 먹던 식단을 집에서도 이어가 보세요. 간단한 재료로 비슷한 효과를 느낄 수 있어요.',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF0E4B2E),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              _aiYoutubeCard(context),
              const SizedBox(height: 10),
              _youtubeResultCard(context, query),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/check'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('체크 화면으로 돌아가기'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _sectionTab(String key, String label, IconData icon) {
    final bool selected = section == key;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => section = key),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFE8F5EE) : const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
            border: selected && key == 'mind'
                ? Border.all(color: const Color(0xFF1B7A4B), width: 2)
                : null,
            boxShadow: selected && key == 'mind'
                ? AppShadows.card
                : const <BoxShadow>[],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                icon,
                size: 16,
                color: selected ? AppColors.primary : AppColors.mutedForeground,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: AppTypography.body14.copyWith(
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? AppColors.primary
                      : AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _recommendationCard(BuildContext context, _RecoCardData rec) {
    final ({Color bg, Color text}) categoryColor = switch (rec.category) {
      '운동' => (bg: const Color(0xFFDBEAFE), text: const Color(0xFF1D4ED8)),
      '명상' => (bg: const Color(0xFFF3E8FF), text: const Color(0xFF7C3AED)),
      '식단' => (bg: const Color(0xFFFFF1E8), text: const Color(0xFFEA580C)),
      '산책' => (bg: const Color(0xFFE8F5EE), text: const Color(0xFF1B7A4B)),
      '수면루틴' => (bg: const Color(0xFFE0F2FE), text: const Color(0xFF0369A1)),
      '체조' => (bg: const Color(0xFFFEF9C3), text: const Color(0xFFA16207)),
      '호흡' => (bg: const Color(0xFFFCE7F3), text: const Color(0xFFDB2777)),
      _ => (bg: const Color(0xFFF3F4F6), text: const Color(0xFF6B7280)),
    };
    final Widget body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            if (rec.category != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: categoryColor.bg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.local_offer_outlined,
                      size: 10,
                      color: categoryColor.text,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      rec.category!,
                      style: AppTypography.body11.copyWith(
                        color: categoryColor.text,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            if (rec.primaryPick) const SizedBox(width: 6),
            if (rec.primaryPick)
              const _StatusPill(
                label: '오늘 1순위',
                color: Colors.white,
                background: AppColors.primary,
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          rec.title,
          style: AppTypography.title16.copyWith(
            color: rec.primaryPick
                ? const Color(0xFF0E4B2E)
                : AppColors.foreground,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          rec.reason,
          style: AppTypography.body13.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            const Icon(
              Icons.bolt_outlined,
              size: 13,
              color: AppColors.mutedForeground,
            ),
            const SizedBox(width: 3),
            Text(
              rec.intensity,
              style: AppTypography.body12.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.schedule_outlined,
              size: 13,
              color: AppColors.mutedForeground,
            ),
            const SizedBox(width: 3),
            Text(
              rec.duration,
              style: AppTypography.body12.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, '/daily/youtube-query'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size.fromHeight(40),
              elevation: 0,
              backgroundColor: rec.primaryPick
                  ? AppColors.primary
                  : Colors.white,
              foregroundColor: rec.primaryPick
                  ? Colors.white
                  : AppColors.primary,
              side: rec.primaryPick
                  ? BorderSide.none
                  : const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            iconAlignment: IconAlignment.end,
            icon: Icon(
              Icons.open_in_new_rounded,
              size: 13,
              color: rec.primaryPick ? Colors.white : AppColors.primary,
            ),
            label: const Text('YouTube로 보기'),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            '외부(YouTube)로 이동합니다',
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            Expanded(
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.add_rounded,
                    size: 14,
                    color: Color(0xFF374151),
                  ),
                  label: Text(
                    '오늘 계획에 넣기',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF374151),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SizedBox(
                height: 36,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    '나중에',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
    if (rec.primaryPick) {
      return Container(
        decoration: BoxDecoration(
          color: const Color(0xFFE8F5EE),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary),
        ),
        padding: const EdgeInsets.all(14),
        child: body,
      );
    }
    return _SurfaceCard(padding: const EdgeInsets.all(14), child: body);
  }

  Widget _mealCard(BuildContext context, _MealData meal) {
    return _SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(switch (meal.type) {
                '아침' => '🌅',
                '점심' => '☀️',
                _ => '🌙',
              }, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 6),
              Text(
                meal.type,
                style: AppTypography.title16.copyWith(
                  color: AppColors.foreground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            meal.title,
            style: AppTypography.title15.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5EE),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.eco_outlined,
                  size: 13,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    meal.point,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: meal.ingredients
                .map(
                  (String ingredient) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      ingredient,
                      style: AppTypography.body11.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              if (meal.youtube) ...<Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/daily/youtube-query'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(38),
                      foregroundColor: const Color(0xFFEF4444),
                      side: const BorderSide(color: Color(0xFFEF4444)),
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 12),
                    label: const Text('레시피 영상'),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(38),
                    foregroundColor: AppColors.mutedForeground,
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  icon: const Icon(Icons.shopping_cart_outlined, size: 14),
                  label: const Text('장보기 메모'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _aiYoutubeCard(BuildContext context) {
    return _SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.auto_awesome_outlined,
                size: 16,
                color: Color(0xFFFF8A3D),
              ),
              const SizedBox(width: 6),
              Text(
                'AI YouTube 추천',
                style: AppTypography.title15.copyWith(
                  color: AppColors.foreground,
                ),
              ),
              const Spacer(),
              const _StatusPill(
                label: '수면루틴',
                color: Colors.white,
                background: Color(0xFFFF8A3D),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '오늘 상태에 맞는 검색어 3개를 추천해 드려요.',
            style: AppTypography.body13.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, '/daily/youtube-query'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.chevron_right_rounded, size: 16),
              label: const Text('YouTube 추천 보기'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _youtubeResultCard(BuildContext context, String query) {
    const List<(String, String, String)> videos = <(String, String, String)>[
      ('시니어 맞춤 10분 전신 스트레칭', '건강TV', '10:23'),
      ('5분 호흡 명상 가이드 (초보자용)', '마음챙김', '5:45'),
      ('잠이 잘 오는 저녁 루틴 ASMR', '수면케어', '8:12'),
      ('의자에서 하는 전신 체조', '실버운동', '12:30'),
    ];
    return _SurfaceCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.play_arrow_rounded,
                size: 16,
                color: Color(0xFFEF4444),
              ),
              const SizedBox(width: 6),
              Text(
                'YouTube 추천',
                style: AppTypography.title15.copyWith(
                  color: AppColors.foreground,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.search_rounded,
                  size: 14,
                  color: Color(0xFF9CA3AF),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    '"$query"',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ...videos.map(
            ((video) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 80,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF1F4),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Color(0xFF6B7280),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          video.$1,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body14.copyWith(
                            color: AppColors.foreground,
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            Text(
                              video.$2,
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.schedule_rounded,
                              size: 12,
                              color: Color(0xFF9CA3AF),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              video.$3,
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.open_in_new_rounded,
                    size: 14,
                    color: Color(0xFFD1D5DB),
                  ),
                ],
              ),
            )),
          ),
          const SizedBox(height: 4),
          Center(
            child: OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(120, 32),
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 12),
              label: const Text('다시 검색'),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              '외부(YouTube)로 이동합니다',
              style: AppTypography.body11.copyWith(
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_rounded),
          color: const Color(0xFF374151),
        ),
        Expanded(
          child: Text(
            title,
            style: AppTypography.h2.copyWith(color: AppColors.foreground),
          ),
        ),
      ],
    );
  }
}

class _SurfaceCard extends StatelessWidget {
  const _SurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget body = Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      padding: padding,
      child: child,
    );
    if (onTap == null) return body;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadii.r16),
        onTap: onTap,
        child: body,
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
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

class _RoundedInfoBadge extends StatelessWidget {
  const _RoundedInfoBadge({
    required this.label,
    required this.icon,
    required this.fg,
    required this.bg,
  });

  final String label;
  final IconData icon;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.body12.copyWith(
              color: fg,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleQuestionTile extends StatelessWidget {
  const _ToggleQuestionTile({
    required this.title,
    required this.subtitle,
    required this.checked,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: checked ? const Color(0xFFFEF9C3) : const Color(0xFFF7F8FA),
          border: Border.all(
            color: checked ? const Color(0xFFF59E0B) : const Color(0xFFE5E7EB),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: <Widget>[
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: checked ? const Color(0xFFF59E0B) : Colors.transparent,
                border: checked
                    ? null
                    : Border.all(color: const Color(0xFFD1D5DB), width: 2),
              ),
              child: checked
                  ? const Icon(Icons.check, size: 13, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFF374151),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MindSliderRow extends StatelessWidget {
  const _MindSliderRow({
    required this.emoji,
    required this.label,
    required this.value,
    required this.leftLabel,
    required this.rightLabel,
    required this.onChanged,
  });

  final String emoji;
  final String label;
  final int value;
  final String leftLabel;
  final String rightLabel;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTypography.title16.copyWith(
                color: AppColors.foreground,
              ),
            ),
            const Spacer(),
            Text(
              '$value',
              style: AppTypography.h2.copyWith(color: AppColors.primary),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 8,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: const Color(0xFFEEF1F4),
            thumbColor: AppColors.primary,
          ),
          child: Slider(
            value: value.toDouble(),
            min: 0,
            max: 10,
            divisions: 10,
            onChanged: onChanged,
          ),
        ),
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                leftLabel,
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
            Expanded(
              child: Text(
                rightLabel,
                textAlign: TextAlign.end,
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Widget _greenGhostAction(
  BuildContext context,
  String label, {
  bool external = false,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5EE),
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            label,
            style: AppTypography.title16.copyWith(color: AppColors.primary),
          ),
          if (external) ...<Widget>[
            const SizedBox(width: 5),
            const Icon(
              Icons.open_in_new_rounded,
              size: 14,
              color: AppColors.primary,
            ),
          ],
        ],
      ),
    ),
  );
}

class _CheckHubItem {
  const _CheckHubItem({
    required this.id,
    required this.title,
    required this.desc,
    required this.time,
    required this.path,
    required this.icon,
    required this.color,
    required this.bg,
  });

  final String id;
  final String title;
  final String desc;
  final String time;
  final String path;
  final IconData icon;
  final Color color;
  final Color bg;
}

class _StressMetric {
  const _StressMetric({
    required this.label,
    required this.value,
    required this.unit,
    required this.statusLabel,
    required this.statusFg,
    required this.statusBg,
    required this.note,
  });

  final String label;
  final String value;
  final String unit;
  final String statusLabel;
  final Color statusFg;
  final Color statusBg;
  final String note;
}

class _MindEnergy {
  const _MindEnergy({
    required this.label,
    required this.statusFg,
    required this.statusBg,
    required this.metaphor,
  });

  final String label;
  final Color statusFg;
  final Color statusBg;
  final String metaphor;
}

class _BrainGame {
  const _BrainGame(this.name, this.area, this.emoji, this.color);

  final String name;
  final String area;
  final String emoji;
  final Color color;
}

class _AreaScore {
  const _AreaScore(this.label, this.score, this.avg, this.color);

  final String label;
  final int score;
  final int avg;
  final Color color;
}

class _Condition {
  const _Condition({required this.label, required this.fg, required this.bg});

  final String label;
  final Color fg;
  final Color bg;
}

class _RecoCardData {
  const _RecoCardData({
    required this.title,
    required this.reason,
    required this.intensity,
    required this.duration,
    this.category,
    this.primaryPick = false,
  });

  final String title;
  final String reason;
  final String intensity;
  final String duration;
  final String? category;
  final bool primaryPick;
}

class _MealData {
  const _MealData({
    required this.type,
    required this.title,
    required this.point,
    required this.ingredients,
    required this.youtube,
  });

  final String type;
  final String title;
  final String point;
  final List<String> ingredients;
  final bool youtube;
}
