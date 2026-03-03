import 'package:flutter/material.dart';

import '../data/village_mock_data.dart';
import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';

const List<String> _filterChips = <String>[
  '전체',
  '수면',
  '리듬',
  '스트레스',
  '인지',
  '정서',
  '사회활동',
];

class _MyCampScheduleItem {
  const _MyCampScheduleItem({
    required this.time,
    required this.name,
    required this.location,
    required this.status,
    this.active = false,
  });

  final String time;
  final String name;
  final String location;
  final String status;
  final bool active;
}

const List<_MyCampScheduleItem> _todaySchedules = <_MyCampScheduleItem>[
  _MyCampScheduleItem(
    time: '07:30',
    name: '아침 명상',
    location: '명상실',
    status: '완료',
  ),
  _MyCampScheduleItem(
    time: '09:00',
    name: '숲길 걷기',
    location: '치유숲',
    status: '진행중',
    active: true,
  ),
  _MyCampScheduleItem(
    time: '14:00',
    name: '자연식 요리',
    location: '쿠킹룸',
    status: '예정',
  ),
  _MyCampScheduleItem(
    time: '16:00',
    name: '숲속 대화',
    location: '쉼터',
    status: '예정',
  ),
];

class CampFullReplacementScreen extends StatefulWidget {
  const CampFullReplacementScreen({super.key});

  @override
  State<CampFullReplacementScreen> createState() =>
      _CampFullReplacementScreenState();
}

class _CampFullReplacementScreenState extends State<CampFullReplacementScreen> {
  String _topSegment = '내 캠프';
  String _activeFilter = '전체';
  String _query = '';
  String _exploreTab = '추천 마을';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(
          '캠프',
          style: AppTypography.h1.copyWith(color: AppColors.foreground),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(3),
          child: Row(
            children: <Widget>[
              Expanded(
                child: _topSegmentButton(
                  selected: _topSegment == '캠프 탐색',
                  label: '캠프 탐색',
                  onTap: () => setState(() => _topSegment = '캠프 탐색'),
                ),
              ),
              Expanded(
                child: _topSegmentButton(
                  selected: _topSegment == '내 캠프',
                  label: '내 캠프',
                  onTap: () => setState(() => _topSegment = '내 캠프'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (_topSegment == '캠프 탐색') ..._buildExploreContent(context),
        if (_topSegment == '내 캠프') ..._buildMyCampContent(context),
      ],
    );
  }

  List<Widget> _buildExploreContent(BuildContext context) {
    final String q = _query.trim();
    final List<Program> filteredPrograms = programs
        .where((Program p) => p.status != 'completed')
        .where(
          (Program p) =>
              _activeFilter == '전체' || p.purpose.contains(_activeFilter),
        )
        .where((Program p) {
          if (q.isEmpty) return true;
          final Village village = villages.firstWhere(
            (Village v) => v.id == p.villageId,
            orElse: () => villages.first,
          );
          return p.name.contains(q) ||
              village.name.contains(q) ||
              village.region.contains(q);
        })
        .toList(growable: false);
    final Set<String> villageIdsByProgram = filteredPrograms
        .map((Program p) => p.villageId)
        .toSet();
    final List<Village> filteredVillages = villages
        .where((Village v) {
          final bool queryMatch =
              q.isEmpty || v.name.contains(q) || v.region.contains(q);
          if (_activeFilter == '전체') return queryMatch;
          return queryMatch && villageIdsByProgram.contains(v.id);
        })
        .toList(growable: false);

    return <Widget>[
      Container(
        color: Colors.white,
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('캠프 찾기', style: AppTypography.h2),
            const SizedBox(height: 10),
            Container(
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.search, size: 18, color: Color(0xFF9CA3AF)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      onChanged: (String value) =>
                          setState(() => _query = value),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: '마을명, 지역, 프로그램 검색',
                        hintStyle: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filterChips
                    .map((String chip) {
                      final bool selected = _activeFilter == chip;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: InkWell(
                          onTap: () => setState(() => _activeFilter = chip),
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            height: 30,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.primary
                                  : const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selected
                                    ? AppColors.primary
                                    : const Color(0xFFD1D5DB),
                              ),
                            ),
                            child: Text(
                              chip,
                              style: AppTypography.body11.copyWith(
                                color: selected
                                    ? Colors.white
                                    : AppColors.mutedForeground,
                              ),
                            ),
                          ),
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(2),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: _exploreTabButton(
                      selected: _exploreTab == '추천 마을',
                      label: '추천 마을',
                      onTap: () => setState(() => _exploreTab = '추천 마을'),
                    ),
                  ),
                  Expanded(
                    child: _exploreTabButton(
                      selected: _exploreTab == '프로그램',
                      label: '프로그램',
                      onTap: () => setState(() => _exploreTab = '프로그램'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      ...(_exploreTab == '추천 마을'
          ? filteredVillages.map(
              (Village village) => _buildExploreVillageCard(context, village),
            )
          : filteredPrograms.map(
              (Program program) => _buildExploreProgramCard(context, program),
            )),
      const SizedBox(height: 10),
      Row(
        children: <Widget>[
          Expanded(
            child: ElevatedButton(
              onPressed: () => setState(() => _topSegment = '내 캠프'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(46),
              ),
              child: const Text('내 캠프 보기'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/explore/bookings'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(46),
              ),
              child: const Text('내 예약 · 결제'),
            ),
          ),
        ],
      ),
    ];
  }

  Widget _exploreTabButton({
    required bool selected,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: selected
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: Text(
          label,
          style: AppTypography.body12.copyWith(
            color: selected ? AppColors.foreground : AppColors.mutedForeground,
          ),
        ),
      ),
    );
  }

  Widget _topSegmentButton({
    required bool selected,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected
              ? <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: Text(
          label,
          style: AppTypography.body13.copyWith(
            color: selected ? const Color(0xFF111827) : const Color(0xFF6B7280),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildExploreVillageCard(BuildContext context, Village village) {
    final List<Program> activePrograms = programs
        .where(
          (Program p) => p.villageId == village.id && p.status != 'completed',
        )
        .toList(growable: false);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/explore/village/${village.id}'),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 112,
                decoration: BoxDecoration(
                  color: village.secondaryColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(village.logo, style: const TextStyle(fontSize: 44)),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(village.name, style: AppTypography.h2),
                        ),
                        const Icon(
                          Icons.star,
                          size: 14,
                          color: Color(0xFFF59E0B),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '4.8',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFFF59E0B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.location_on_outlined,
                          size: 13,
                          color: Color(0xFF9CA3AF),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          village.region,
                          style: AppTypography.body11.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      village.description,
                      style: AppTypography.body13.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '진행중·예정 프로그램 ${activePrograms.length}개 →',
                      style: AppTypography.body13.copyWith(
                        color: village.primaryColor,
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
  }

  Widget _buildExploreProgramCard(BuildContext context, Program program) {
    final Village village = villages.firstWhere(
      (Village v) => v.id == program.villageId,
      orElse: () => villages.first,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/explore/program/${program.id}'),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(village.logo, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(program.name, style: AppTypography.title16),
                        Text(
                          village.name,
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _programStatusChip(program.status),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 13,
                    color: Color(0xFF9CA3AF),
                  ),
                  const SizedBox(width: 3),
                  Text(
                    '${program.startDate.substring(5)} ~ ${program.endDate.substring(5)}',
                    style: AppTypography.body11.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₩${_formatPrice(program.price)}',
                    style: AppTypography.body11.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${program.enrolled}/${program.capacity}명',
                    style: AppTypography.body11.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: program.purpose
                    .map((String purpose) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: village.secondaryColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          purpose,
                          style: AppTypography.body10.copyWith(
                            color: village.primaryColor,
                          ),
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _programStatusChip(String status) {
    Color bg;
    Color fg;
    String label;
    switch (status) {
      case 'active':
        bg = const Color(0xFFE8F5EE);
        fg = const Color(0xFF1B7A4B);
        label = '진행중';
        break;
      case 'upcoming':
        bg = const Color(0xFFE0F2FE);
        fg = const Color(0xFF0284C7);
        label = '모집중';
        break;
      default:
        bg = const Color(0xFFE5E7EB);
        fg = const Color(0xFF6B7280);
        label = '완료';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: AppTypography.body10.copyWith(color: fg)),
    );
  }

  String _formatPrice(int value) {
    final String raw = value.toString();
    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < raw.length; i++) {
      if (i > 0 && (raw.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(raw[i]);
    }
    return buffer.toString();
  }

  List<Widget> _buildMyCampContent(BuildContext context) {
    return <Widget>[
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFE2EEE8),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFCCE0D4)),
        ),
        child: Row(
          children: <Widget>[
            const Text('🏔️', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '고라데이 치유마을 · 3월 치유캠프',
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '03.10~03.17',
                    style: AppTypography.body12.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'D-15',
                style: AppTypography.body12.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _CampSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                const Text('🏔️', style: TextStyle(fontSize: 22)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('안녕하세요, 김영숙님', style: AppTypography.h2),
                      Text(
                        '고라데이 치유마을에서의 하루를 시작해보세요',
                        style: AppTypography.body13.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: <Widget>[
                Text('참여 진행률', style: AppTypography.body14),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'D-15',
                    style: AppTypography.body11.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: 0.0,
                minHeight: 8,
                backgroundColor: const Color(0xFFE5E7EB),
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Text(
                  '03.10 시작',
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const Spacer(),
                Text(
                  '0% 진행',
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const Spacer(),
                Text(
                  '03.17 종료',
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _CampSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text('오늘 일정', style: AppTypography.title16),
                const Spacer(),
                TextButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/village/schedule'),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        '전체 일정',
                        style: AppTypography.body12.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._todaySchedules.map((item) {
              final bool active = item.active;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0xFFE3EEE9)
                        : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(14),
                    border: active
                        ? Border.all(color: AppColors.primary, width: 1.2)
                        : null,
                  ),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 56,
                        child: Text(
                          item.time,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.visible,
                          style: AppTypography.title16.copyWith(
                            color: const Color(0xFF374151),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(item.name, style: AppTypography.title15),
                            const SizedBox(height: 2),
                            Text(
                              '◉ ${item.location}',
                              style: AppTypography.body11.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _scheduleStatusChip(item.status),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _CampSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('담당 코디네이터', style: AppTypography.title16),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8F5EE),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text('👩‍⚕️', style: AppTypography.title16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('이수진 코디네이터', style: AppTypography.title16),
                      Text(
                        '근무시간 08:00~20:00',
                        style: AppTypography.body13.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5EE),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.phone_in_talk_outlined,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _CampSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text('보호자 연결 상태', style: AppTypography.title16),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDDF4E8),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '연결됨',
                    style: AppTypography.body11.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Text(
                  '♡',
                  style: AppTypography.title15.copyWith(
                    color: const Color(0xFFEC4899),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text('김민수 (자녀)', style: AppTypography.body14)),
                Text(
                  '요약 공유 중',
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        children: <Widget>[
          Expanded(
            child: _quickActionCard(
              icon: Icons.restaurant_outlined,
              iconColor: const Color(0xFFF59E0B),
              iconBg: const Color(0xFFFFF5E8),
              label: '식단',
              onTap: () => Navigator.pushNamed(context, '/village/meal'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _quickActionCard(
              icon: Icons.bed_outlined,
              iconColor: const Color(0xFF7C3AED),
              iconBg: const Color(0xFFF3E8FF),
              label: '숙소',
              onTap: () => Navigator.pushNamed(context, '/village/room'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _quickActionCard(
              icon: Icons.campaign_outlined,
              iconColor: const Color(0xFF0EA5E9),
              iconBg: const Color(0xFFE0F2FE),
              label: '공지',
              onTap: () => Navigator.pushNamed(context, '/village/notices'),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _quickActionCard(
              icon: Icons.chat_bubble_outline,
              iconColor: const Color(0xFFEC4899),
              iconBg: const Color(0xFFFCE7F3),
              label: '문의',
              onTap: () => Navigator.pushNamed(context, '/village/inquiry'),
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      _CampSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('오늘 내 컨디션', style: AppTypography.title16),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: _conditionTile(
                    icon: Icons.nightlight_round,
                    iconColor: const Color(0xFF6366F1),
                    iconBg: const Color(0xFFEEF2FF),
                    label: '수면',
                    value: '6.5시간',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _conditionTile(
                    icon: Icons.monitor_heart_outlined,
                    iconColor: const Color(0xFF1B7A4B),
                    iconBg: const Color(0xFFE8F5EE),
                    label: '스트레스',
                    value: '낮음',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: _conditionTile(
                    icon: Icons.favorite_border,
                    iconColor: const Color(0xFFEC4899),
                    iconBg: const Color(0xFFFCE7F3),
                    label: '자율신경',
                    value: '안정',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _conditionTile(
                    icon: Icons.psychology_alt_outlined,
                    iconColor: const Color(0xFFF59E0B),
                    iconBg: const Color(0xFFFFF7E8),
                    label: '인지활력',
                    value: '72점',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Center(
        child: Text(
          '현재 고라데이 치유마을 · 3월 치유캠프 기준 정보입니다',
          style: AppTypography.body11.copyWith(color: const Color(0xFF9CA3AF)),
        ),
      ),
    ];
  }

  Widget _scheduleStatusChip(String status) {
    Color bg;
    Color fg;
    switch (status) {
      case '완료':
        bg = const Color(0xFFE5E7EB);
        fg = const Color(0xFF6B7280);
        break;
      case '진행중':
        bg = const Color(0xFFE8F5EE);
        fg = AppColors.primary;
        break;
      default:
        bg = const Color(0xFFE0F2FE);
        fg = const Color(0xFF0284C7);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(status, style: AppTypography.body10.copyWith(color: fg)),
    );
  }

  Widget _quickActionCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 88,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: AppShadows.card,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 17, color: iconColor),
            ),
            const SizedBox(height: 8),
            Text(label, style: AppTypography.body13),
          ],
        ),
      ),
    );
  }

  Widget _conditionTile({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: AppTypography.body11.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(value, style: AppTypography.title15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CampSurface extends StatelessWidget {
  const _CampSurface({required this.child});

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
