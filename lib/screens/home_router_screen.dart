import 'package:flutter/material.dart';

import '../components/lucide_icon.dart';
import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';
import 'route_replacement_screens.dart';

class HomeRouterScreen extends StatelessWidget {
  const HomeRouterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    return switch (appState.mode) {
      UserMode.participant => const _ParticipantHomeScreen(),
      UserMode.guardian => const _GuardianHomeScreen(),
      UserMode.coordinator => const CoordinatorHomeReplacementScreen(),
      UserMode.admin => const _ParticipantHomeScreen(),
      UserMode.elder => const _ParticipantHomeScreen(),
    };
  }
}

class _ParticipantHomeScreen extends StatefulWidget {
  const _ParticipantHomeScreen();

  @override
  State<_ParticipantHomeScreen> createState() => _ParticipantHomeScreenState();
}

class _ParticipantHomeScreenState extends State<_ParticipantHomeScreen> {
  String _segment = 'daily';
  final List<_PlanItem> _planItems = <_PlanItem>[
    _PlanItem(id: '1', label: '아침 측정(스트레스)', done: false),
    _PlanItem(id: '2', label: '오늘 프로그램 참여 2개', done: false),
    _PlanItem(id: '3', label: '저녁 마음 체크', done: false),
  ];

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: _segment == 'camp'
                        ? Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5EE),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            child: Text(
                              'Day ${appState.currentDay} · ${appState.totalDays - 1}박${appState.totalDays}일 캠프',
                              style: AppTypography.body13.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                const Icon(
                                  Icons.cloud_done,
                                  size: 12,
                                  color: Color(0xFF15803D),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '동기화됨 · 방금',
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF15803D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                  const SizedBox(width: 8),
                  _iconCircle(
                    icon: const LucideIcon(
                      reactName: 'Bell',
                      size: 20,
                      color: Color(0xFF374151),
                    ),
                    background: AppColors.background,
                    badge: true,
                  ),
                  const SizedBox(width: 8),
                  _iconCircle(
                    icon: const LucideIcon(
                      reactName: 'User',
                      size: 20,
                      color: AppColors.primary,
                    ),
                    background: const Color(0xFFE8F5EE),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _segmentSwitch(),
            ],
          ),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Text(
            '진단이 아닌, 생활 속 상태 점검과 회복 기록',
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
        Container(height: 1, color: const Color(0xFFEEF1F4)),
        if (_segment == 'daily')
          ..._buildDaily(appState)
        else
          ..._buildCamp(appState),
      ],
    );
  }

  List<Widget> _buildDaily(AppState appState) {
    return <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: _campChoiceCard(
          title: '고라데이 치유마을 · 3월 치유캠프',
          subtitle: '진행중 · D-15',
          selected: true,
          trailing: '입장',
          onTap: () => Navigator.pushNamed(context, '/camp'),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        child: _campChoiceCard(
          title: '해솔 치유마을 · 해양 치유 3기',
          subtitle: '시작까지 D-18',
          selected: false,
          statusChip: '예정',
          onTap: () {},
        ),
      ),
      Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '${appState.userName}님, 오늘은\n리듬을 안정시키는 날이에요',
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 22,
                fontWeight: FontWeight.w600,
                height: 1.4,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '어제 잠이 얕아서 배터리가 덜 충전됐을 수 있어요.',
              style: AppTypography.body14.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    '오늘의 리듬 안정도',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    child: Text(
                      '⚠ 보통',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFFF59E0B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF1F4),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: 0.62,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    '62',
                    style: AppTypography.h1.copyWith(
                      color: AppColors.foreground,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      '/100',
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                '수면 규칙성과 활동량을 기반으로 한 생활 리듬 점수예요. 의학적 지표가 아닌 생활 습관 점수입니다.',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/daily/activity/auto-1'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('가벼운 산책 20분 시작'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/daily/plan'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    textStyle: AppTypography.body14.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('오늘의 계획 보기'),
                ),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              _metricCard(
                icon: 'Moon',
                title: '수면',
                value: '5.2',
                unit: '시간',
                change: '기준선 대비 -18%',
                changeColor: const Color(0xFFF59E0B),
                metaphor: '배터리 충전이 60%에서 멈춘 것과 비슷해요',
                showActions: true,
                onTap: () => Navigator.pushNamed(context, '/check/sleep'),
                onPrimaryTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(width: 12),
              _metricCard(
                icon: 'Heart',
                title: '스트레스',
                value: '62',
                unit: '점',
                change: '기준선 대비 +12%',
                changeColor: const Color(0xFFF59E0B),
                metaphor: '엔진이 살짝 과열된 상태와 비슷해요',
                showActions: true,
                onTap: () => Navigator.pushNamed(context, '/check/stress'),
                onPrimaryTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Sparkles',
                    size: 16,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 6),
                  Text('오늘의 컨디션 이야기', style: AppTypography.title16),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  _conditionChip('깊은 수면 부족'),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  _conditionChip('회복 느림'),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  _conditionChip('스트레스 상승'),
                ],
              ),
              const SizedBox(height: 10),
              const Divider(height: 1, color: Color(0xFFE5E7EB)),
              const SizedBox(height: 10),
              Text(
                '그래서 오늘은...',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 10),
              _softActionButton(
                label: '10분 호흡 명상 보기',
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(height: 8),
              _softActionButton(
                label: '가벼운 산책 20분',
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/activity/auto-1'),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Text('오늘의 추천', style: AppTypography.title16),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        child: _card(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5EE),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF1B7A4B)),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDBEAFE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '운동',
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF2563EB),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B7A4B),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '오늘 1순위',
                        style: AppTypography.body10.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text('아침 스트레칭 가이드', style: AppTypography.title16),
                const SizedBox(height: 4),
                Text(
                  '수면이 짧았을 때 가벼운 스트레칭이 활력에 도움이 될 수 있어요',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF4B5563),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    const LucideIcon(
                      reactName: 'Zap',
                      size: 12,
                      color: Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '가벼움',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const LucideIcon(
                      reactName: 'Clock',
                      size: 12,
                      color: Color(0xFF6B7280),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '8분',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/daily/youtube-query'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const <Widget>[
                        Text('YouTube로 보기'),
                        SizedBox(width: 4),
                        Icon(Icons.open_in_new, size: 14),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    '외부(YouTube)로 이동합니다',
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: SizedBox(
                        height: 38,
                        child: OutlinedButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/daily/plan'),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFFF3F4F6),
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            '+ 오늘 계획에 넣기',
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF4B5563),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 38,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          '나중에',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Row(
          children: <Widget>[
            Expanded(child: Text('오늘의 식단 아이디어', style: AppTypography.title16)),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/daily/food'),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const <Widget>[
                  Text('전체 보기'),
                  SizedBox(width: 2),
                  Icon(Icons.chevron_right, size: 14),
                ],
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              _mealCard(
                type: '아침',
                title: '따뜻한 오트밀 & 제철 과일',
                point: '따뜻한 식사로 하루를 시작해요',
                ingredients: '오트밀, 바나나, 꿀, 견과류',
                emoji: '🌅',
              ),
              const SizedBox(width: 12),
              _mealCard(
                type: '점심',
                title: '현미밥 & 된장찌개 정식',
                point: '소화에 좋은 가벼운 한식이에요',
                ingredients: '현미, 두부, 된장, 계절 나물',
                emoji: '☀️',
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _card(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF7F2EA),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: <Widget>[
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5EE),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.park_outlined,
                      size: 20,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('리듬 리셋이 필요하신가요?', style: AppTypography.title15),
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
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/camp'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const <Widget>[
                        Text('둘러보기'),
                        SizedBox(width: 2),
                        Icon(Icons.chevron_right, size: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/daily/plan'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[
                Text('오늘의 계획 시작하기'),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 18),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  List<Widget> _buildCamp(AppState appState) {
    final int doneCount = _planItems
        .where((_PlanItem item) => item.done)
        .length;
    final double doneRatio = _planItems.isEmpty
        ? 0
        : doneCount / _planItems.length;

    return <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: _campChoiceCard(
          title: '고라데이 치유마을 · 3월 치유캠프',
          subtitle: '진행중 · D-15',
          selected: true,
          trailing: '입장',
          onTap: () => Navigator.pushNamed(context, '/camp'),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        child: _campChoiceCard(
          title: '해솔 치유마을 · 해양 치유 3기',
          subtitle: '시작까지 D-18',
          selected: false,
          statusChip: '예정',
          onTap: () {},
        ),
      ),
      Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '${appState.userName}님, 오늘은\n회복을 늘리는 날이에요',
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 22,
                fontWeight: FontWeight.w600,
                height: 1.4,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '어제 수면이 짧아서 피로가 남아 있을 수 있어요.',
              style: AppTypography.body14.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Sparkles',
                    size: 16,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 6),
                  Text('오늘의 계획', style: AppTypography.title16),
                  const Spacer(),
                  Text(
                    '$doneCount/${_planItems.length} 완료',
                    style: AppTypography.body13.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF1F4),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: doneRatio.clamp(0, 1),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ..._planItems.map((_PlanItem item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => setState(() => item.done = !item.done),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: item.done
                                  ? AppColors.primary.withValues(alpha: 0.12)
                                  : Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: item.done
                                    ? AppColors.primary
                                    : const Color(0xFFD1D5DB),
                              ),
                            ),
                            child: item.done
                                ? const Icon(
                                    Icons.check,
                                    size: 16,
                                    color: AppColors.primary,
                                  )
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item.label,
                              style: AppTypography.title16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              _metricCard(
                icon: 'Moon',
                title: '수면',
                value: '5.2',
                unit: '시간',
                change: '기준선 대비 -18%',
                changeColor: const Color(0xFFF59E0B),
                metaphor: '배터리 충전이 60%에서 멈춘 것과 비슷해요',
                showActions: true,
                onTap: () => Navigator.pushNamed(context, '/check/sleep'),
                onPrimaryTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(width: 12),
              _metricCard(
                icon: 'Heart',
                title: '스트레스',
                value: '62',
                unit: '점',
                change: '기준선 대비 +12%',
                changeColor: const Color(0xFFF59E0B),
                metaphor: '엔진이 살짝 과열된 상태와 비슷해요',
                showActions: true,
                onTap: () => Navigator.pushNamed(context, '/check/stress'),
                onPrimaryTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Row(
          children: <Widget>[
            Expanded(
              child: SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/camp'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    foregroundColor: AppColors.primary,
                  ),
                  child: const Text('오늘 일정 보기'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/check'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('체크인 하기'),
                ),
              ),
            ),
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Sparkles',
                    size: 16,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 6),
                  Text('오늘의 컨디션 이야기', style: AppTypography.title16),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  _conditionChip('깊은 수면 부족'),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  _conditionChip('회복 느림'),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  _conditionChip('스트레스 상승'),
                ],
              ),
              const SizedBox(height: 10),
              const Divider(height: 1, color: Color(0xFFE5E7EB)),
              const SizedBox(height: 10),
              Text(
                '그래서 오늘은...',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 10),
              _softActionButton(
                label: '10분 호흡 명상 보기',
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/youtube-query'),
              ),
              const SizedBox(height: 8),
              _softActionButton(
                label: '가벼운 산책 20분',
                onTap: () =>
                    Navigator.pushNamed(context, '/daily/activity/auto-1'),
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/check'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const <Widget>[
                Text('지금 체크하기'),
                SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 18),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  Widget _segmentSwitch() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(3),
      child: Row(
        children: <Widget>[
          _segmentButton('daily', '일상'),
          _segmentButton('camp', '캠프'),
        ],
      ),
    );
  }

  Widget _segmentButton(String key, String label) {
    final bool active = _segment == key;
    return Expanded(
      child: SizedBox(
        height: 42,
        child: TextButton(
          onPressed: () => setState(() => _segment = key),
          style: TextButton.styleFrom(
            backgroundColor: active ? Colors.white : Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: active ? AppColors.primary : Colors.transparent,
                width: 1.8,
              ),
            ),
          ),
          child: Text(
            label,
            style: AppTypography.body13.copyWith(
              color: active ? AppColors.foreground : AppColors.mutedForeground,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconCircle({
    required Widget icon,
    required Color background,
    bool badge = false,
  }) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        children: <Widget>[
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),
            child: Center(child: icon),
          ),
          if (badge)
            Positioned(
              top: 3,
              right: 3,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF8A3D),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }

  Widget _metricCard({
    required String icon,
    required String title,
    required String value,
    required String unit,
    required String change,
    required Color changeColor,
    required String metaphor,
    VoidCallback? onTap,
    VoidCallback? onPrimaryTap,
    bool showActions = false,
  }) {
    return SizedBox(
      width: 280,
      child: _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5EE),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: LucideIcon(
                      reactName: icon,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(title, style: AppTypography.title16),
                const Spacer(),
                Text(
                  change,
                  style: AppTypography.body13.copyWith(color: changeColor),
                ),
              ],
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: <TextSpan>[
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFDF3CD),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '⚠ 주의 필요',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFFC58100),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              metaphor,
              style: AppTypography.body12.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            if (showActions) ...<Widget>[
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: OutlinedButton(
                        onPressed: onTap,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          foregroundColor: AppColors.primary,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const <Widget>[
                            Text('자세히'),
                            SizedBox(width: 2),
                            Icon(Icons.chevron_right, size: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 40,
                      child: ElevatedButton(
                        onPressed: onPrimaryTap,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          '오늘 추천 보기',
                          style: AppTypography.body13.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _mealCard({
    required String type,
    required String title,
    required String point,
    required String ingredients,
    required String emoji,
  }) {
    return SizedBox(
      width: 260,
      child: _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(emoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 6),
                Text(
                  type,
                  style: AppTypography.title16.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(title, style: AppTypography.title15),
            const SizedBox(height: 4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5EE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '🍃 $point',
                style: AppTypography.body12.copyWith(color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: ingredients
                  .split(',')
                  .map((String item) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        item.trim(),
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 36,
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/daily/youtube-query'),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFEF4444)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        foregroundColor: const Color(0xFFEF4444),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text('레시피 영상'),
                            SizedBox(width: 3),
                            Icon(Icons.open_in_new, size: 14),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SizedBox(
                    height: 36,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFD1D5DB)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        foregroundColor: const Color(0xFF6B7280),
                      ),
                      child: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text('장보기 메모'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _campChoiceCard({
    required String title,
    required String subtitle,
    required bool selected,
    String? trailing,
    String? statusChip,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE8F5EE) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : const Color(0xFFE5E7EB),
            width: selected ? 1.2 : 1,
          ),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: <Widget>[
            const Text('🏔️', style: TextStyle(fontSize: 20)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: AppTypography.title15),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    trailing,
                    style: AppTypography.body13.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ],
              ),
            if (statusChip != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusChip,
                  style: AppTypography.body10.copyWith(
                    color: const Color(0xFF0EA5E9),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _conditionChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5EE),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: AppTypography.body12.copyWith(color: AppColors.primary),
      ),
    );
  }

  Widget _softActionButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFDCEBDF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: AppTypography.body14.copyWith(color: AppColors.primary),
        ),
      ),
    );
  }
}

class _GuardianHomeScreen extends StatelessWidget {
  const _GuardianHomeScreen();

  @override
  Widget build(BuildContext context) {
    final List<_WeeklyPoint> weekly = <_WeeklyPoint>[
      _WeeklyPoint('월', 68),
      _WeeklyPoint('화', 72),
      _WeeklyPoint('수', 60),
      _WeeklyPoint('목', 65),
      _WeeklyPoint('금', 70),
      _WeeklyPoint('토', 75),
      _WeeklyPoint('일', 62),
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Lock',
                    size: 16,
                    color: Color(0xFF6B7280),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '보호자 모드 (읽기 전용)',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '오늘 요약',
                style: AppTypography.h1.copyWith(color: AppColors.foreground),
              ),
              const SizedBox(height: 4),
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Clock',
                    size: 12,
                    color: Color(0xFF9CA3AF),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '최근 동기화: 오후 2:30',
                    style: AppTypography.body11.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E8),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(12),
            child: Text(
              '이 화면은 참가자 동의 범위 내에서만 보여요.',
              style: AppTypography.body12.copyWith(
                color: const Color(0xFFEA580C),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: <Widget>[
              _guardianSummaryCard(
                icon: 'Moon',
                label: '수면',
                value: '보통',
                desc: '적정 수준이에요',
                iconColor: AppColors.primary,
              ),
              const SizedBox(height: 12),
              _guardianSummaryCard(
                icon: 'Activity',
                label: '활동',
                value: '양호',
                desc: '목표 달성 중이에요',
                iconColor: const Color(0xFF22C55E),
              ),
              const SizedBox(height: 12),
              _guardianSummaryCard(
                icon: 'Heart',
                label: '스트레스',
                value: '주의',
                desc: '조금 높은 편이에요',
                iconColor: const Color(0xFFF59E0B),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.card,
            ),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const LucideIcon(
                      reactName: 'TrendingUp',
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text('주간 리듬 요약', style: AppTypography.title15),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 80,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: weekly.map((_WeeklyPoint p) {
                      final double h = (p.value / 100) * 60 + 8;
                      return SizedBox(
                        width: 28,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Container(
                              width: 6,
                              height: h,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(99),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              p.day,
                              style: AppTypography.body11.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '이번 주 평균 리듬 안정도: 67점',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/report'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const <Widget>[
                  LucideIcon(
                    reactName: 'FileText',
                    size: 18,
                    color: Colors.white,
                  ),
                  SizedBox(width: 6),
                  Text('캠프/주간 리포트 보기'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _guardianSummaryCard({
    required String icon,
    required String label,
    required String value,
    required String desc,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.card,
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F5EE),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: LucideIcon(reactName: icon, size: 20, color: iconColor),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: AppTypography.body14.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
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
}

class _PlanItem {
  _PlanItem({required this.id, required this.label, required this.done});

  final String id;
  final String label;
  bool done;
}

class _WeeklyPoint {
  const _WeeklyPoint(this.day, this.value);

  final String day;
  final int value;
}
