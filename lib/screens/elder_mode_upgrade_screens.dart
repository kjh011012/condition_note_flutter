import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../components/lucide_icon.dart';
import '../data/village_mock_data.dart';
import '../design_system/shadows.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';

class ElderHomeUpgradeScreen extends StatefulWidget {
  const ElderHomeUpgradeScreen({super.key});

  @override
  State<ElderHomeUpgradeScreen> createState() => _ElderHomeUpgradeScreenState();
}

class _ElderHomeUpgradeScreenState extends State<ElderHomeUpgradeScreen> {
  _ElderVideoCategory _selectedCategory = _ElderVideoCategory.exercise;
  String? _expandedStatusKey;

  static const List<_ElderStatusItem> _statusItems = <_ElderStatusItem>[
    _ElderStatusItem(
      key: 'sleep',
      score: 75,
      label: '수면',
      emoji: '😴',
      desc: '6시간 30분',
      metaphor: '나무가 쉬듯 조금 더 푹 쉬면 좋겠어요',
    ),
    _ElderStatusItem(
      key: 'stress',
      score: 85,
      label: '스트레스',
      emoji: '😌',
      desc: '낮음',
      metaphor: '잔잔한 호수처럼 마음이 평온해요',
    ),
    _ElderStatusItem(
      key: 'heart',
      score: 90,
      label: '심장',
      emoji: '💓',
      desc: '안정',
      metaphor: '시계추처럼 규칙적으로 뛰고 있어요',
    ),
    _ElderStatusItem(
      key: 'activity',
      score: 60,
      label: '활동',
      emoji: '🚶',
      desc: '3,200보',
      metaphor: '꽃밭 산책 한 바퀴 정도 걸으셨어요',
    ),
    _ElderStatusItem(
      key: 'cognitive',
      score: 80,
      label: '두뇌',
      emoji: '🧠',
      desc: '양호',
      metaphor: '오늘 머리가 맑고 또렷해요',
    ),
  ];

  static const List<_ElderTodoItem> _todoItems = <_ElderTodoItem>[
    _ElderTodoItem(
      emoji: '🌅',
      label: '아침 스트레스 측정하기',
      done: true,
      time: '07:30',
    ),
    _ElderTodoItem(emoji: '🚶', label: '산책 30분 하기', done: false, time: '10:00'),
    _ElderTodoItem(emoji: '🧠', label: '두뇌 체조 하기', done: false, time: '14:00'),
    _ElderTodoItem(
      emoji: '🌙',
      label: '저녁 마음 체크하기',
      done: false,
      time: '20:00',
    ),
  ];

  static const List<_ElderVideoCategoryInfo> _categoryInfos =
      <_ElderVideoCategoryInfo>[
        _ElderVideoCategoryInfo(
          category: _ElderVideoCategory.exercise,
          label: '운동',
          emoji: '🏃',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
        ),
        _ElderVideoCategoryInfo(
          category: _ElderVideoCategory.brain,
          label: '두뇌',
          emoji: '🧠',
          color: Color(0xFF7C3AED),
          bg: Color(0xFFF3E8FF),
        ),
        _ElderVideoCategoryInfo(
          category: _ElderVideoCategory.mood,
          label: '마음',
          emoji: '🎵',
          color: Color(0xFFEC4899),
          bg: Color(0xFFFFF1F2),
        ),
        _ElderVideoCategoryInfo(
          category: _ElderVideoCategory.meal,
          label: '식사',
          emoji: '🥗',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
        ),
      ];

  static const List<_ElderVideoItem> _videos = <_ElderVideoItem>[
    _ElderVideoItem(
      id: 'v1',
      title: '어르신 아침 스트레칭 15분',
      channel: '건강한 시니어TV',
      duration: '15:20',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.exercise,
      reason: '활동량이 조금 부족해요. 가벼운 스트레칭으로 시작해보세요',
    ),
    _ElderVideoItem(
      id: 'v2',
      title: '앉아서 하는 관절 체조',
      channel: '시니어 건강교실',
      duration: '12:45',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.exercise,
      reason: '관절을 부드럽게 풀어주는 운동이에요',
    ),
    _ElderVideoItem(
      id: 'v3',
      title: '낙상 예방 균형 운동 10분',
      channel: '대한노인체육회',
      duration: '10:30',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.exercise,
      reason: '균형감각을 키워 넘어지지 않도록 도와줘요',
    ),
    _ElderVideoItem(
      id: 'v4',
      title: '치매 예방! 손가락 두뇌 체조',
      channel: '치매예방TV',
      duration: '8:15',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.brain,
      reason: '손가락 운동은 두뇌를 깨우는 최고의 방법이에요',
    ),
    _ElderVideoItem(
      id: 'v5',
      title: '숫자 맞추기 두뇌 게임',
      channel: '시니어 브레인',
      duration: '11:00',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.brain,
      reason: '재미있는 게임으로 머리를 맑게 해요',
    ),
    _ElderVideoItem(
      id: 'v6',
      title: '기억력 높이는 노래 부르기',
      channel: '건강한 시니어TV',
      duration: '14:30',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.brain,
      reason: '익숙한 노래를 따라 부르면 기억력에 좋아요',
    ),
    _ElderVideoItem(
      id: 'v7',
      title: '마음이 편안해지는 자연 소리',
      channel: '힐링사운드',
      duration: '30:00',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.mood,
      reason: '스트레스가 낮은 지금, 더 편안해지세요',
    ),
    _ElderVideoItem(
      id: 'v8',
      title: '신나는 트로트 메들리 모음',
      channel: '추억의 가요',
      duration: '45:00',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.mood,
      reason: '신나는 노래로 기분을 더 좋게 만들어요',
    ),
    _ElderVideoItem(
      id: 'v9',
      title: '5분 호흡 명상 (어르신용)',
      channel: '마음수련',
      duration: '5:30',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.mood,
      reason: '깊은 호흡으로 하루를 가볍게 시작해요',
    ),
    _ElderVideoItem(
      id: 'v10',
      title: '어르신 건강 아침 식단 3가지',
      channel: '시니어 밥상',
      duration: '9:40',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.meal,
      reason: '맛있고 영양 가득한 아침 만들기',
    ),
    _ElderVideoItem(
      id: 'v11',
      title: '뼈 건강에 좋은 음식 총정리',
      channel: '건강 밥상',
      duration: '13:20',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.meal,
      reason: '튼튼한 뼈를 위한 식단을 알아봐요',
    ),
    _ElderVideoItem(
      id: 'v12',
      title: '혈당 관리 간식 만들기',
      channel: '시니어 요리교실',
      duration: '11:15',
      youtubeId: 'dQw4w9WgXcQ',
      category: _ElderVideoCategory.meal,
      reason: '달달하면서도 건강한 간식이에요',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final int avgScore =
        (_statusItems.map((e) => e.score).reduce((int a, int b) => a + b) /
                _statusItems.length)
            .round();
    final String overallEmoji = avgScore >= 80
        ? '🌟'
        : (avgScore >= 60 ? '☀️' : (avgScore >= 40 ? '🌤️' : '🌧️'));
    final String overallText = avgScore >= 80
        ? '오늘 컨디션이 아주 좋아요!'
        : (avgScore >= 60
              ? '오늘 상태가 괜찮아요'
              : (avgScore >= 40 ? '조금 쉬어가는 것도 좋겠어요' : '오늘은 무리하지 마세요'));
    final Color overallColor = avgScore >= 80
        ? const Color(0xFF1B7A4B)
        : (avgScore >= 60
              ? const Color(0xFF0EA5E9)
              : (avgScore >= 40
                    ? const Color(0xFFF59E0B)
                    : const Color(0xFFDC2626)));
    final List<_ElderVideoItem> filtered = _videos
        .where((item) => item.category == _selectedCategory)
        .toList(growable: false);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Color(0xFFE8F5EE), Color(0xFFF0F4FF)],
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Text(
                    '안녕하세요',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 15,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  Spacer(),
                  Text(
                    '3월 2일 월요일',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${appState.userName}님 😊',
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
          child: Column(
            children: <Widget>[
              _ElderSurfaceCard(
                borderRadius: 24,
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            overallEmoji,
                            style: const TextStyle(fontSize: 36),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: <Widget>[
                                    Text(
                                      '$avgScore',
                                      style: TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w700,
                                        color: overallColor,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    const Padding(
                                      padding: EdgeInsets.only(bottom: 6),
                                      child: Text(
                                        '/ 100점',
                                        style: TextStyle(
                                          fontFamily: AppTypography.fontFamily,
                                          fontSize: 16,
                                          color: Color(0xFF9CA3AF),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  overallText,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 18,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 320,
                      height: 260,
                      child: _RadarChartCard(
                        labels: _statusItems
                            .map((e) => '${e.emoji} ${e.label}')
                            .toList(growable: false),
                        values: _statusItems
                            .map((e) => e.score.toDouble())
                            .toList(growable: false),
                        color: overallColor,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        children: _statusItems
                            .map((item) {
                              final bool expanded =
                                  _expandedStatusKey == item.key;
                              return Column(
                                children: <Widget>[
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        _expandedStatusKey = expanded
                                            ? null
                                            : item.key;
                                      });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 12,
                                      ),
                                      child: Row(
                                        children: <Widget>[
                                          SizedBox(
                                            width: 40,
                                            child: Text(
                                              item.emoji,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                fontSize: 24,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              item.label,
                                              style: const TextStyle(
                                                fontFamily:
                                                    AppTypography.fontFamily,
                                                fontSize: 17,
                                                color: Color(0xFF111827),
                                              ),
                                            ),
                                          ),
                                          Text(
                                            item.desc,
                                            style: const TextStyle(
                                              fontFamily:
                                                  AppTypography.fontFamily,
                                              fontSize: 16,
                                              color: Color(0xFF374151),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          SizedBox(
                                            width: 50,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(999),
                                              child: LinearProgressIndicator(
                                                value: item.score / 100,
                                                minHeight: 8,
                                                backgroundColor: const Color(
                                                  0xFFF3F4F6,
                                                ),
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                      Color
                                                    >(
                                                      item.score >= 80
                                                          ? const Color(
                                                              0xFF1B7A4B,
                                                            )
                                                          : (item.score >= 60
                                                                ? const Color(
                                                                    0xFFF59E0B,
                                                                  )
                                                                : const Color(
                                                                    0xFFDC2626,
                                                                  )),
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (expanded)
                                    Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.only(
                                        left: 52,
                                        right: 2,
                                        bottom: 8,
                                      ),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF7F8FA),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            '💬 ${item.metaphor}',
                                            style: const TextStyle(
                                              fontFamily:
                                                  AppTypography.fontFamily,
                                              fontSize: 15,
                                              height: 1.6,
                                              color: Color(0xFF374151),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            '점수: ${item.score}점 · 참고 정보이며 의료 진단이 아닙니다',
                                            style: const TextStyle(
                                              fontFamily:
                                                  AppTypography.fontFamily,
                                              fontSize: 12,
                                              color: Color(0xFF9CA3AF),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  const Divider(
                                    height: 1,
                                    color: Color(0xFFF3F4F6),
                                  ),
                                ],
                              );
                            })
                            .toList(growable: false),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _ElderSectionTitle('오늘 할 일'),
              const SizedBox(height: 10),
              ..._todoItems.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: item.done
                        ? null
                        : () => Navigator.pushNamed(context, '/elder/check'),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: item.done
                            ? const Color(0xFFF3F4F6)
                            : const Color(0xFFFFFBEB),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: <Widget>[
                          Text(
                            item.emoji,
                            style: const TextStyle(fontSize: 26),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.label,
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 17,
                                    color: item.done
                                        ? const Color(0xFF9CA3AF)
                                        : const Color(0xFF111827),
                                    decoration: item.done
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                                Text(
                                  item.time,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 13,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          item.done
                              ? const Text('✅', style: TextStyle(fontSize: 22))
                              : const Icon(
                                  Icons.chevron_right,
                                  color: Color(0xFFD1D5DB),
                                  size: 24,
                                ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
              _ElderSectionTitle('📺 오늘의 추천 영상'),
              const SizedBox(height: 10),
              SizedBox(
                height: 52,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _categoryInfos
                      .map((info) {
                        final bool selected =
                            info.category == _selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: InkWell(
                            onTap: () => setState(
                              () => _selectedCategory = info.category,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: selected ? info.bg : Colors.white,
                                borderRadius: BorderRadius.circular(999),
                                border: selected
                                    ? null
                                    : Border.all(
                                        color: const Color(0xFFE5E7EB),
                                      ),
                                boxShadow: selected
                                    ? const <BoxShadow>[
                                        BoxShadow(
                                          color: Color(0x1A000000),
                                          blurRadius: 8,
                                          offset: Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Row(
                                children: <Widget>[
                                  Text(
                                    info.emoji,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    info.label,
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 15,
                                      color: selected
                                          ? info.color
                                          : const Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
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
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text('🤖', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        switch (_selectedCategory) {
                          _ElderVideoCategory.exercise =>
                            '오늘 활동량이 조금 부족해요. 가벼운 운동으로 몸을 깨워보세요!',
                          _ElderVideoCategory.brain =>
                            '두뇌 점수가 양호해요. 꾸준히 두뇌 운동을 하면 더 좋아져요!',
                          _ElderVideoCategory.mood =>
                            '마음이 평온한 날이에요. 좋아하는 음악으로 기분을 더 높여보세요!',
                          _ElderVideoCategory.meal =>
                            '건강한 식사는 모든 건강의 기초예요. 맛있는 레시피를 추천해요!',
                        },
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 14,
                          height: 1.6,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              ...filtered.map((video) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('YouTube 열기: ${video.title}')),
                      );
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: _ElderSurfaceCard(
                      borderRadius: 20,
                      child: Column(
                        children: <Widget>[
                          Container(
                            height: 56,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: <Color>[
                                  Color(0xFFDC2626),
                                  Color(0xFFB91C1C),
                                ],
                              ),
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: const LucideIcon(
                                    reactName: 'Play',
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    'YouTube',
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 11,
                                      color: Color(0xCCFFFFFF),
                                    ),
                                  ),
                                ),
                                Text(
                                  video.duration,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 12,
                                    color: Color(0x99FFFFFF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  video.title,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 17,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  video.channel,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 13,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF7F8FA),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '💡 ${video.reason}',
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 13,
                                      height: 1.5,
                                      color: Color(0xFF374151),
                                    ),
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
              const SizedBox(height: 6),
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {},
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFDC2626,
                          ).withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const LucideIcon(
                          reactName: 'Phone',
                          size: 28,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '도움이 필요하면',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 20,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                            Text(
                              '코디네이터에게 전화하기',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 15,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Color(0xFFDC2626),
                        size: 24,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                '이 정보는 생활 참고용이며, 의료 진단이 아닙니다.\n불편하신 점은 코디네이터에게 말씀해주세요.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ElderCheckUpgradeScreen extends StatefulWidget {
  const ElderCheckUpgradeScreen({super.key});

  @override
  State<ElderCheckUpgradeScreen> createState() =>
      _ElderCheckUpgradeScreenState();
}

class _ElderCheckUpgradeScreenState extends State<ElderCheckUpgradeScreen> {
  int _stepIndex = 0;
  bool _showFollowUp = false;
  final Map<String, _ElderAnswer> _answers = <String, _ElderAnswer>{};

  static const List<_ElderStepConfig> _steps = <_ElderStepConfig>[
    _ElderStepConfig(
      key: 'mood',
      title: '오늘 기분이 어떠세요?',
      subtitle: '하나만 눌러주세요',
      emoji: '😊',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '😊',
          label: '좋아요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '😐',
          label: '보통이에요',
          value: 'normal',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 60,
        ),
        _ElderStepOption(
          emoji: '😔',
          label: '안 좋아요',
          value: 'bad',
          color: Color(0xFFDC2626),
          bg: Color(0xFFFEF2F2),
          score: 30,
        ),
      ],
      followUp: _ElderFollowUpConfig(
        question: '기분이 안 좋다면, 어떤 느낌인가요?',
        type: _FollowUpType.select,
        options: <_ElderFollowUpOption>[
          _ElderFollowUpOption(emoji: '😢', label: '슬퍼요', value: 'sad'),
          _ElderFollowUpOption(emoji: '😤', label: '짜증나요', value: 'irritated'),
          _ElderFollowUpOption(emoji: '😰', label: '불안해요', value: 'anxious'),
          _ElderFollowUpOption(emoji: '😞', label: '외로워요', value: 'lonely'),
          _ElderFollowUpOption(emoji: '🤷', label: '잘 모르겠어요', value: 'unknown'),
        ],
      ),
    ),
    _ElderStepConfig(
      key: 'body',
      title: '몸 상태는 어떠세요?',
      subtitle: '전체적인 느낌을 골라주세요',
      emoji: '💪',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '💪',
          label: '괜찮아요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '🤕',
          label: '좀 불편해요',
          value: 'discomfort',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 55,
        ),
        _ElderStepOption(
          emoji: '😫',
          label: '많이 힘들어요',
          value: 'bad',
          color: Color(0xFFDC2626),
          bg: Color(0xFFFEF2F2),
          score: 25,
        ),
      ],
      followUp: _ElderFollowUpConfig(
        question: '어디가 불편하세요?',
        type: _FollowUpType.select,
        options: <_ElderFollowUpOption>[
          _ElderFollowUpOption(emoji: '🦵', label: '다리/무릎', value: 'leg'),
          _ElderFollowUpOption(emoji: '🤚', label: '어깨/팔', value: 'shoulder'),
          _ElderFollowUpOption(emoji: '😵‍💫', label: '머리/어지러움', value: 'head'),
          _ElderFollowUpOption(emoji: '🫁', label: '가슴/숨', value: 'chest'),
          _ElderFollowUpOption(emoji: '🤢', label: '배/소화', value: 'stomach'),
          _ElderFollowUpOption(emoji: '📍', label: '기타', value: 'other'),
        ],
      ),
    ),
    _ElderStepConfig(
      key: 'sleep',
      title: '어젯밤 잠은 잘 주무셨나요?',
      subtitle: '수면 상태를 알려주세요',
      emoji: '🌙',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '😴',
          label: '잘 잤어요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '😪',
          label: '좀 부족해요',
          value: 'normal',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 55,
        ),
        _ElderStepOption(
          emoji: '😵',
          label: '못 잤어요',
          value: 'bad',
          color: Color(0xFFDC2626),
          bg: Color(0xFFFEF2F2),
          score: 25,
        ),
      ],
      followUp: _ElderFollowUpConfig(
        question: '몇 시간 정도 주무셨나요?',
        type: _FollowUpType.slider,
        sliderMin: 2,
        sliderMax: 10,
        sliderUnit: '시간',
        sliderLabels: <String>['2시간', '4시간', '6시간', '8시간', '10시간'],
      ),
    ),
    _ElderStepConfig(
      key: 'appetite',
      title: '식사는 잘 하셨나요?',
      subtitle: '오늘 식사 상태를 알려주세요',
      emoji: '🍚',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '😋',
          label: '맛있게 먹었어요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '🤏',
          label: '조금 먹었어요',
          value: 'little',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 55,
        ),
        _ElderStepOption(
          emoji: '🚫',
          label: '못 먹었어요',
          value: 'none',
          color: Color(0xFFDC2626),
          bg: Color(0xFFFEF2F2),
          score: 20,
        ),
      ],
      followUp: _ElderFollowUpConfig(
        question: '식사가 어려웠다면, 이유가 있나요?',
        type: _FollowUpType.select,
        options: <_ElderFollowUpOption>[
          _ElderFollowUpOption(
            emoji: '🤢',
            label: '입맛이 없어요',
            value: 'no_appetite',
          ),
          _ElderFollowUpOption(
            emoji: '😖',
            label: '소화가 안 돼요',
            value: 'indigestion',
          ),
          _ElderFollowUpOption(emoji: '🦷', label: '씹기 불편해요', value: 'chewing'),
          _ElderFollowUpOption(emoji: '🤷', label: '특별한 이유 없어요', value: 'none'),
        ],
      ),
    ),
    _ElderStepConfig(
      key: 'social',
      title: '다른 분들과 어울리셨나요?',
      subtitle: '사람들과의 교류를 알려주세요',
      emoji: '🤝',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '🥰',
          label: '즐겁게 어울렸어요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '🙂',
          label: '조금 이야기했어요',
          value: 'some',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 60,
        ),
        _ElderStepOption(
          emoji: '🏠',
          label: '혼자 있었어요',
          value: 'alone',
          color: Color(0xFF6B7280),
          bg: Color(0xFFF3F4F6),
          score: 35,
        ),
      ],
    ),
    _ElderStepConfig(
      key: 'cognitive',
      title: '머리가 맑으세요?',
      subtitle: '오늘 집중력/기억력은 어떠세요',
      emoji: '🧠',
      options: <_ElderStepOption>[
        _ElderStepOption(
          emoji: '✨',
          label: '맑고 또렷해요',
          value: 'good',
          color: Color(0xFF1B7A4B),
          bg: Color(0xFFE8F5EE),
          score: 90,
        ),
        _ElderStepOption(
          emoji: '🌫️',
          label: '좀 흐려요',
          value: 'foggy',
          color: Color(0xFFF59E0B),
          bg: Color(0xFFFEF3C7),
          score: 55,
        ),
        _ElderStepOption(
          emoji: '😶‍🌫️',
          label: '많이 멍해요',
          value: 'bad',
          color: Color(0xFFDC2626),
          bg: Color(0xFFFEF2F2),
          score: 25,
        ),
      ],
    ),
  ];

  bool get _isDone => _stepIndex >= _steps.length;

  bool _needsFollowUp(_ElderStepConfig step, String mainValue) {
    if (step.followUp == null) return false;
    return mainValue == 'bad' ||
        mainValue == 'discomfort' ||
        mainValue == 'none' ||
        mainValue == 'little';
  }

  void _onMainSelect(_ElderStepConfig step, _ElderStepOption option) {
    setState(() {
      _answers[step.key] = _ElderAnswer(
        main: option.value,
        score: option.score.toDouble(),
      );
    });

    if (_needsFollowUp(step, option.value)) {
      Future<void>.delayed(const Duration(milliseconds: 250), () {
        if (!mounted) return;
        setState(() => _showFollowUp = true);
      });
      return;
    }

    Future<void>.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _showFollowUp = false;
        _stepIndex += 1;
      });
    });
  }

  void _onFollowUpSelect(_ElderStepConfig step, String value) {
    setState(() {
      final _ElderAnswer? answer = _answers[step.key];
      if (answer != null) {
        _answers[step.key] = answer.copyWith(followUp: value);
      }
    });
    Future<void>.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() {
        _showFollowUp = false;
        _stepIndex += 1;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isDone) {
      final double avg = _answers.isEmpty
          ? 0
          : _answers.values.map((e) => e.score).reduce((a, b) => a + b) /
                _answers.length;
      final int avgScore = avg.round();
      final ({String emoji, String text, String sub, Color color}) result =
          switch (avgScore) {
            >= 80 => (
              emoji: '🌟',
              text: '오늘 컨디션이 아주 좋으세요!',
              sub: '이 좋은 컨디션을 유지해보세요',
              color: const Color(0xFF1B7A4B),
            ),
            >= 60 => (
              emoji: '☀️',
              text: '오늘 상태가 괜찮으세요',
              sub: '가벼운 산책이나 운동을 추천해요',
              color: const Color(0xFF0EA5E9),
            ),
            >= 40 => (
              emoji: '🌤️',
              text: '조금 쉬어가면 좋겠어요',
              sub: '무리하지 마시고 편히 쉬세요',
              color: const Color(0xFFF59E0B),
            ),
            _ => (
              emoji: '🌧️',
              text: '오늘은 쉬는 게 좋겠어요',
              sub: '불편하시면 코디네이터에게 말씀해주세요',
              color: const Color(0xFFDC2626),
            ),
          };
      return ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const SizedBox(height: 12),
          const Center(
            child: Text(
              '체크 완료',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 18,
                color: Color(0xFF111827),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              children: <Widget>[
                Text(result.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(height: 2),
                Text(
                  '$avgScore점',
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: result.color,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  result.text,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 20,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  result.sub,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 15,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  height: 240,
                  child: _RadarChartCard(
                    labels: _steps
                        .map((s) => '${s.emoji} ${s.title.substring(0, 2)}')
                        .toList(growable: false),
                    values: _steps
                        .map((s) => _answers[s.key]?.score ?? 50)
                        .toList(growable: false),
                    color: result.color,
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FA),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: _steps
                        .map((step) {
                          final _ElderAnswer? answer = _answers[step.key];
                          if (answer == null) return const SizedBox.shrink();
                          final _ElderStepOption option = step.options
                              .firstWhere((o) => o.value == answer.main);
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              children: <Widget>[
                                Text(
                                  step.emoji,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    step.title
                                        .replaceAll('?', '')
                                        .replaceAll('？', ''),
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 16,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                Text(
                                  option.emoji,
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  option.label,
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 15,
                                    color: option.color,
                                  ),
                                ),
                              ],
                            ),
                          );
                        })
                        .toList(growable: false),
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5EE),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('🤖', style: TextStyle(fontSize: 24)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'AI 코디의 한마디',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 15,
                                color: Color(0xFF1B7A4B),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '"오늘 영숙님의 몸은 봄볕 아래 따뜻하게 기지개를 켜는 나무 같아요. 수면은 물을 충분히 준 것처럼 좋고, 활동은 아직 새싹이 돋는 중이에요. 가벼운 산책 한 바퀴 어떠세요?"',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 16,
                                height: 1.6,
                                color: Color(0xFF374151),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '* AI가 생성한 참고 코멘트이며, 의료 조언이 아닙니다',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/elder'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B7A4B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      textStyle: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    child: const Text('홈으로 돌아가기'),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    final _ElderStepConfig step = _steps[_stepIndex];
    final _ElderAnswer? current = _answers[step.key];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      children: <Widget>[
        Row(
          children: <Widget>[
            InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () {
                if (_showFollowUp) {
                  setState(() => _showFollowUp = false);
                  return;
                }
                if (_stepIndex > 0) {
                  setState(() => _stepIndex -= 1);
                  return;
                }
                Navigator.maybePop(context);
              },
              child: const SizedBox(
                width: 48,
                height: 48,
                child: Icon(
                  Icons.chevron_left,
                  size: 30,
                  color: Color(0xFF374151),
                ),
              ),
            ),
            Expanded(
              child: Column(
                children: <Widget>[
                  Row(
                    children: List<Widget>.generate(_steps.length, (int index) {
                      return Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 1),
                          height: 6,
                          decoration: BoxDecoration(
                            color: index <= _stepIndex
                                ? const Color(0xFF1B7A4B)
                                : const Color(0xFFE5E7EB),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_stepIndex + 1} / ${_steps.length}',
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 12),
        if (!_showFollowUp) ...<Widget>[
          Center(child: Text(step.emoji, style: const TextStyle(fontSize: 48))),
          const SizedBox(height: 10),
          Text(
            step.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 24,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            step.subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 15,
              color: Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 20),
          ...step.options.map((option) {
            final bool selected = current?.main == option.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _onMainSelect(step, option),
                borderRadius: BorderRadius.circular(20),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: option.bg,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? option.color : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: selected
                        ? <BoxShadow>[
                            BoxShadow(
                              color: option.color.withValues(alpha: 0.12),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    children: <Widget>[
                      Text(option.emoji, style: const TextStyle(fontSize: 38)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          option.label,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 21,
                            color: option.color,
                          ),
                        ),
                      ),
                      if (selected)
                        Icon(Icons.check_circle, color: option.color, size: 24),
                    ],
                  ),
                ),
              ),
            );
          }),
        ] else ...<Widget>[
          Container(
            margin: const EdgeInsets.only(top: 30),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                '조금 더 알려주세요',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 14,
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            step.followUp?.question ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 22,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 16),
          if (step.followUp?.type == _FollowUpType.select)
            ...?step.followUp?.options?.map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => _onFollowUpSelect(step, option.value),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: current?.followUp == option.value
                          ? const Color(0xFFE8F5EE)
                          : const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: current?.followUp == option.value
                            ? const Color(0xFF1B7A4B)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: <Widget>[
                        Text(
                          option.emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          option.label,
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 18,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          if (step.followUp?.type == _FollowUpType.slider) ...<Widget>[
            Builder(
              builder: (BuildContext context) {
                final double currentValue = current?.sliderValue ?? 6;
                final double min = step.followUp?.sliderMin ?? 2;
                final double max = step.followUp?.sliderMax ?? 10;
                return Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          currentValue.toStringAsFixed(1).replaceAll('.0', ''),
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 40,
                            color: Color(0xFF6366F1),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          step.followUp?.sliderUnit ?? '시간',
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 20,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: currentValue,
                      min: min,
                      max: max,
                      divisions: ((max - min) * 2).round(),
                      activeColor: const Color(0xFF6366F1),
                      onChanged: (double value) {
                        setState(() {
                          final _ElderAnswer? answer = _answers[step.key];
                          if (answer != null) {
                            _answers[step.key] = answer.copyWith(
                              sliderValue: value,
                            );
                          }
                        });
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:
                          (step.followUp?.sliderLabels ?? const <String>[])
                              .map((label) {
                                return Text(
                                  label,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 12,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                );
                              })
                              .toList(growable: false),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _showFollowUp = false;
                            _stepIndex += 1;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1B7A4B),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 18,
                          ),
                        ),
                        child: const Text('다음으로'),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
          const SizedBox(height: 6),
          TextButton(
            onPressed: () {
              setState(() {
                _showFollowUp = false;
                _stepIndex += 1;
              });
            },
            child: const Text(
              '건너뛰기',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 15,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class ElderReportUpgradeScreen extends StatefulWidget {
  const ElderReportUpgradeScreen({super.key});

  @override
  State<ElderReportUpgradeScreen> createState() =>
      _ElderReportUpgradeScreenState();
}

class _ElderReportUpgradeScreenState extends State<ElderReportUpgradeScreen> {
  String? _expandedCategoryKey;
  bool _showAIDetail = false;

  static const List<_ElderWeeklyCompareItem> _weeklyCompare =
      <_ElderWeeklyCompareItem>[
        _ElderWeeklyCompareItem(label: '😴 수면', thisWeek: 75, lastWeek: 65),
        _ElderWeeklyCompareItem(label: '😌 스트레스', thisWeek: 85, lastWeek: 80),
        _ElderWeeklyCompareItem(label: '💓 심장', thisWeek: 90, lastWeek: 88),
        _ElderWeeklyCompareItem(label: '🚶 활동', thisWeek: 60, lastWeek: 55),
        _ElderWeeklyCompareItem(label: '🧠 두뇌', thisWeek: 80, lastWeek: 72),
      ];

  static const List<_ElderCategoryDetail> _categories = <_ElderCategoryDetail>[
    _ElderCategoryDetail(
      key: 'sleep',
      emoji: '😴',
      label: '수면',
      thisWeek: 75,
      lastWeek: 65,
      color: Color(0xFF6366F1),
      bg: Color(0xFFF0F4FF),
      metaphorGood: '물컵이 거의 가득 찼어요. 충분히 푹 주무셨네요!',
      metaphorNormal: '물컵이 반 정도 채워져 있어요. 조금 더 자면 좋겠어요.',
      metaphorBad: '물컵이 비어가고 있어요. 수면이 부족해요.',
      details: <String>[
        '평균 수면: 6시간 30분',
        '가장 잘 잔 날: 화요일 (7시간)',
        '가장 못 잔 날: 금요일 (5시간)',
      ],
      tip: '잠자기 1시간 전부터 밝은 빛을 줄여보세요',
    ),
    _ElderCategoryDetail(
      key: 'stress',
      emoji: '😌',
      label: '스트레스',
      thisWeek: 85,
      lastWeek: 80,
      color: Color(0xFF1B7A4B),
      bg: Color(0xFFE8F5EE),
      metaphorGood: '호수가 잔잔해요. 마음이 아주 편안하시네요!',
      metaphorNormal: '호수에 잔물결이 있어요. 대체로 괜찮지만 가끔 신경 쓰이는 일이 있네요.',
      metaphorBad: '호수에 파도가 치고 있어요. 마음이 많이 힘드시네요.',
      details: <String>['주간 평균: 낮음~보통', '가장 편안한 날: 토요일', '조금 높았던 날: 수요일'],
      tip: '깊은 호흡을 5번 해보세요. 호수가 잔잔해져요',
    ),
    _ElderCategoryDetail(
      key: 'heart',
      emoji: '💓',
      label: '심장 리듬',
      thisWeek: 90,
      lastWeek: 88,
      color: Color(0xFFEC4899),
      bg: Color(0xFFFFF1F2),
      metaphorGood: '시계추가 규칙적으로 흔들리고 있어요. 심장이 아주 건강해요!',
      metaphorNormal: '시계추가 가끔 흔들려요. 대체로 괜찮지만 관심을 가져주세요.',
      metaphorBad: '시계추가 불규칙해요. 코디네이터에게 말씀해주세요.',
      details: <String>['평균 심박: 72회/분', '안정 시 심박: 68회/분', '자율신경 균형: 양호'],
      tip: '규칙적인 산책이 심장 건강에 도움돼요',
    ),
    _ElderCategoryDetail(
      key: 'activity',
      emoji: '🚶',
      label: '활동량',
      thisWeek: 60,
      lastWeek: 55,
      color: Color(0xFFF59E0B),
      bg: Color(0xFFFEF3C7),
      metaphorGood: '꽃밭을 두 바퀴 산책한 것처럼 충분히 움직이셨어요!',
      metaphorNormal: '꽃밭을 한 바퀴 돌 정도 걸으셨어요. 조금 더 걸어볼까요?',
      metaphorBad: '아직 정원 입구에 계세요. 가볍게 몇 걸음이라도 걸어보세요.',
      details: <String>[
        '평균 걸음: 3,800보',
        '가장 많이 걸은 날: 목요일 (5,200보)',
        '프로그램 참여: 5/7일',
      ],
      tip: '식후 10분 산책만 해도 건강에 아주 좋아요',
    ),
    _ElderCategoryDetail(
      key: 'cognitive',
      emoji: '🧠',
      label: '두뇌 활동',
      thisWeek: 80,
      lastWeek: 72,
      color: Color(0xFF7C3AED),
      bg: Color(0xFFF3E8FF),
      metaphorGood: '전구에 불이 환하게 켜져 있어요! 머리가 아주 맑으시네요!',
      metaphorNormal: '전구가 깜박이고 있어요. 두뇌 운동을 하면 더 밝아져요.',
      metaphorBad: '전구가 좀 어두워요. 충분히 쉬시고, 간단한 퍼즐을 해보세요.',
      details: <String>['인지 반응: 양호', '기억 체크: 평균 이상', '집중력: 안정적'],
      tip: '손가락 체조나 숫자 맞추기가 두뇌에 좋아요',
    ),
  ];

  static const List<_ElderDailyCheck> _dailyChecks = <_ElderDailyCheck>[
    _ElderDailyCheck(
      day: '월',
      emoji: '😊',
      score: 82,
      mood: '😊',
      sleep: '😴',
      body: '💪',
      appetite: '😋',
      social: '🥰',
      brain: '✨',
    ),
    _ElderDailyCheck(
      day: '화',
      emoji: '😊',
      score: 78,
      mood: '😊',
      sleep: '😪',
      body: '💪',
      appetite: '😋',
      social: '🙂',
      brain: '✨',
    ),
    _ElderDailyCheck(
      day: '수',
      emoji: '😐',
      score: 65,
      mood: '😐',
      sleep: '😴',
      body: '🤕',
      appetite: '🤏',
      social: '🙂',
      brain: '🌫️',
    ),
    _ElderDailyCheck(
      day: '목',
      emoji: '😊',
      score: 85,
      mood: '😊',
      sleep: '😴',
      body: '💪',
      appetite: '😋',
      social: '🥰',
      brain: '✨',
    ),
    _ElderDailyCheck(
      day: '금',
      emoji: '😔',
      score: 52,
      mood: '😔',
      sleep: '😵',
      body: '😫',
      appetite: '🤏',
      social: '🏠',
      brain: '🌫️',
    ),
    _ElderDailyCheck(
      day: '토',
      emoji: '😊',
      score: 88,
      mood: '😊',
      sleep: '😴',
      body: '💪',
      appetite: '😋',
      social: '🥰',
      brain: '✨',
    ),
    _ElderDailyCheck(
      day: '일',
      emoji: '📋',
      score: 0,
      mood: '-',
      sleep: '-',
      body: '-',
      appetite: '-',
      social: '-',
      brain: '-',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final int thisWeekAvg =
        (_weeklyCompare.map((e) => e.thisWeek).reduce((a, b) => a + b) /
                _weeklyCompare.length)
            .round();
    final int lastWeekAvg =
        (_weeklyCompare.map((e) => e.lastWeek).reduce((a, b) => a + b) /
                _weeklyCompare.length)
            .round();
    final int diff = thisWeekAvg - lastWeekAvg;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[Color(0xFFF0F4FF), Color(0xFFF3E8FF)],
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '이번 주 리포트',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 15,
                  color: Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${appState.userName}님의 한 주',
                style: const TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 26,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                '2026.02.24 ~ 03.02',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            children: <Widget>[
              _ElderSurfaceCard(
                borderRadius: 24,
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
                      child: Column(
                        children: <Widget>[
                          Text(
                            diff >= 0 ? '📈' : '📉',
                            style: const TextStyle(fontSize: 42),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: <Widget>[
                              Text(
                                '$thisWeekAvg점',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 32,
                                  fontWeight: FontWeight.w700,
                                  color: diff >= 0
                                      ? const Color(0xFF1B7A4B)
                                      : const Color(0xFFDC2626),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Padding(
                                padding: EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '/ 100',
                                  style: TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 15,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text.rich(
                            TextSpan(
                              text: '지난주($lastWeekAvg점)보다 ',
                              style: const TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 18,
                                color: Color(0xFF111827),
                              ),
                              children: <InlineSpan>[
                                TextSpan(
                                  text:
                                      '${diff.abs()}점 ${diff >= 0 ? '좋아졌어요' : '떨어졌어요'}',
                                  style: TextStyle(
                                    color: diff >= 0
                                        ? const Color(0xFF1B7A4B)
                                        : const Color(0xFFDC2626),
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 290,
                      child: _RadarChartCard(
                        labels: _weeklyCompare
                            .map((e) => e.label)
                            .toList(growable: false),
                        values: _weeklyCompare
                            .map((e) => e.thisWeek.toDouble())
                            .toList(growable: false),
                        secondaryValues: _weeklyCompare
                            .map((e) => e.lastWeek.toDouble())
                            .toList(growable: false),
                        color: const Color(0xFF1B7A4B),
                        secondaryColor: const Color(0xFFD1D5DB),
                        legendPrimary: '이번주',
                        legendSecondary: '지난주',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5EE),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('🤖', style: TextStyle(fontSize: 28)),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'AI 코디의 주간 해설',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 16,
                                  color: Color(0xFF1B7A4B),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                '영숙님, 이번 주는 봄날 꽃밭의 나무처럼 전반적으로 잘 자라고 계세요. 뿌리(수면)에 물을 더 주면 좋겠고, 잎사귀(활동)를 조금 더 펼치면 햇빛(두뇌)도 더 잘 받을 수 있어요.',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 17,
                                  height: 1.7,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () =>
                          setState(() => _showAIDetail = !_showAIDetail),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _showAIDetail ? '간단히 보기 △' : '더 자세히 보기 ▽',
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 15,
                            color: Color(0xFF1B7A4B),
                          ),
                        ),
                      ),
                    ),
                    if (_showAIDetail)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(top: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Column(
                          children: <Widget>[
                            _AIDetailLine(
                              emoji: '🌊',
                              title: '수면 (뿌리)',
                              text:
                                  '이번 주 수면은 지난주보다 나아졌어요. 나무의 뿌리가 더 깊이 내려간 것처럼, 몸이 더 잘 쉬었어요.',
                            ),
                            _AIDetailLine(
                              emoji: '🌿',
                              title: '스트레스 (줄기)',
                              text:
                                  '마음이 잔잔한 호수처럼 평온했어요. 수요일에 잠깐 바람이 불었지만 금방 다시 고요해졌어요.',
                            ),
                            _AIDetailLine(
                              emoji: '❤️',
                              title: '심장 (뿌리)',
                              text: '시계추처럼 규칙적으로 뛰고 있어요. 이번 주 가장 좋은 부분이에요!',
                            ),
                            _AIDetailLine(
                              emoji: '🌱',
                              title: '활동 (잎)',
                              text: '잎사귀가 아직 작아요. 식후 10분 산책만 추가해도 더 무성해질 거예요.',
                            ),
                            _AIDetailLine(
                              emoji: '💡',
                              title: '두뇌 (햇빛)',
                              text: '전구가 밝게 빛나고 있어요! 지난주보다 8점이나 좋아졌어요.',
                            ),
                            SizedBox(height: 4),
                            Text(
                              '* AI가 생성한 참고 해설이며, 의료 진단이나 처방이 아닙니다',
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11,
                                color: Color(0xFF9CA3AF),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const _ElderSectionTitle('항목별 변화'),
              const SizedBox(height: 4),
              const Text(
                '물컵이 가득 찰수록 좋은 상태예요',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 14,
                  color: Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(height: 10),
              ..._categories.map((cat) {
                final bool expanded = _expandedCategoryKey == cat.key;
                final int trendDiff = cat.thisWeek - cat.lastWeek;
                final String metaphor = cat.thisWeek >= 75
                    ? cat.metaphorGood
                    : (cat.thisWeek >= 50
                          ? cat.metaphorNormal
                          : cat.metaphorBad);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () => setState(
                      () => _expandedCategoryKey = expanded ? null : cat.key,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: cat.bg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              _WaterCup(
                                percent: cat.thisWeek.toDouble(),
                                color: cat.color,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Row(
                                      children: <Widget>[
                                        Text(
                                          cat.emoji,
                                          style: const TextStyle(fontSize: 22),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          cat.label,
                                          style: const TextStyle(
                                            fontFamily:
                                                AppTypography.fontFamily,
                                            fontSize: 19,
                                            color: Color(0xFF111827),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      metaphor,
                                      style: const TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 15,
                                        height: 1.5,
                                        color: Color(0xFF374151),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                children: <Widget>[
                                  Icon(
                                    trendDiff > 0
                                        ? Icons.trending_up
                                        : (trendDiff < 0
                                              ? Icons.trending_down
                                              : Icons.remove),
                                    size: 20,
                                    color: trendDiff > 0
                                        ? const Color(0xFF1B7A4B)
                                        : (trendDiff < 0
                                              ? const Color(0xFFDC2626)
                                              : const Color(0xFF6B7280)),
                                  ),
                                  Text(
                                    '${trendDiff > 0 ? '+' : ''}$trendDiff',
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 13,
                                      color: trendDiff >= 0
                                          ? const Color(0xFF1B7A4B)
                                          : const Color(0xFFDC2626),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (expanded) ...<Widget>[
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Column(
                                children: cat.details
                                    .map((detail) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: Row(
                                          children: <Widget>[
                                            const Text(
                                              '•',
                                              style: TextStyle(
                                                fontFamily:
                                                    AppTypography.fontFamily,
                                                fontSize: 13,
                                                color: Color(0xFF6B7280),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                detail,
                                                style: const TextStyle(
                                                  fontFamily:
                                                      AppTypography.fontFamily,
                                                  fontSize: 15,
                                                  color: Color(0xFF374151),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    })
                                    .toList(growable: false),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  const Text(
                                    '💡',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      cat.tip,
                                      style: const TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 14,
                                        height: 1.5,
                                        color: Color(0xFF374151),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 8),
              const _ElderSectionTitle('이번 주 한눈에'),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: _dailyChecks
                          .map((item) {
                            final Color bg = item.score >= 80
                                ? const Color(0xFFE8F5EE)
                                : (item.score >= 60
                                      ? const Color(0xFFFEF3C7)
                                      : (item.score > 0
                                            ? const Color(0xFFFEF2F2)
                                            : const Color(0xFFF3F4F6)));
                            return Column(
                              children: <Widget>[
                                Text(
                                  item.day,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 13,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: bg,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    item.emoji,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                ),
                                if (item.score > 0)
                                  Text(
                                    '${item.score}점',
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 11,
                                      color: Color(0xFF9CA3AF),
                                    ),
                                  ),
                              ],
                            );
                          })
                          .toList(growable: false),
                    ),
                    const SizedBox(height: 10),
                    const Divider(height: 1, color: Color(0xFFE5E7EB)),
                    const SizedBox(height: 8),
                    ...<
                          ({
                            String label,
                            String Function(_ElderDailyCheck) getter,
                          })
                        >[
                          (label: '기분', getter: (_ElderDailyCheck d) => d.mood),
                          (
                            label: '수면',
                            getter: (_ElderDailyCheck d) => d.sleep,
                          ),
                          (label: '몸', getter: (_ElderDailyCheck d) => d.body),
                          (
                            label: '식사',
                            getter: (_ElderDailyCheck d) => d.appetite,
                          ),
                          (
                            label: '교류',
                            getter: (_ElderDailyCheck d) => d.social,
                          ),
                          (
                            label: '두뇌',
                            getter: (_ElderDailyCheck d) => d.brain,
                          ),
                        ]
                        .map((row) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: <Widget>[
                                SizedBox(
                                  width: 36,
                                  child: Text(
                                    row.label,
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 12,
                                      color: Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: _dailyChecks
                                        .map((d) {
                                          return SizedBox(
                                            width: 24,
                                            child: Text(
                                              row.getter(d),
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                fontSize: 18,
                                              ),
                                            ),
                                          );
                                        })
                                        .toList(growable: false),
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBEB),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      '🎯 다음 주 목표',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 18,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...const <({String emoji, String text, String reason})>[
                      (
                        emoji: '🚶',
                        text: '하루 4,000보 이상 걷기',
                        reason: '활동량을 조금만 더 늘려봐요',
                      ),
                      (
                        emoji: '😴',
                        text: '매일 7시간 이상 자기',
                        reason: '수면이 모든 건강의 시작이에요',
                      ),
                      (
                        emoji: '🧠',
                        text: '두뇌 체조 매일 1회',
                        reason: '두뇌가 더 밝아질 거예요',
                      ),
                    ].map((goal) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: <Widget>[
                            Text(
                              goal.emoji,
                              style: const TextStyle(fontSize: 28),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    goal.text,
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 17,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    goal.reason,
                                    style: const TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 13,
                                      color: Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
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
              const Text(
                '이 리포트는 생활 속 변화를 참고하기 위한 것이며,\n의료 진단이나 처방이 아닙니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ElderExploreUpgradeScreen extends StatelessWidget {
  const ElderExploreUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Program> upcomingPrograms = programs
        .where((p) => p.status != 'completed')
        .take(4)
        .toList(growable: false);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: const Color(0xFFFFFBEB),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '치유마을 찾기 🏕️',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 26,
                  color: Color(0xFF111827),
                ),
              ),
              SizedBox(height: 2),
              Text(
                '가까운 치유마을을 찾아보세요',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '추천 프로그램',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 20,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 10),
              ...upcomingPrograms.map((program) {
                final Village village = villages.firstWhere(
                  (v) => v.id == program.villageId,
                );
                final int days = DateTime.parse(
                  program.endDate,
                ).difference(DateTime.parse(program.startDate)).inDays;
                final int spotsLeft = program.capacity - program.enrolled;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/explore/program/${program.id}',
                    ),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        children: <Widget>[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: village.secondaryColor,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Text(
                                  village.logo,
                                  style: const TextStyle(fontSize: 36),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        village.name,
                                        style: const TextStyle(
                                          fontFamily: AppTypography.fontFamily,
                                          fontSize: 18,
                                          color: Color(0xFF111827),
                                        ),
                                      ),
                                      Text(
                                        '📍 ${village.region}',
                                        style: const TextStyle(
                                          fontFamily: AppTypography.fontFamily,
                                          fontSize: 14,
                                          color: Color(0xFF6B7280),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  program.name,
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 20,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '📅 ${program.startDate.substring(5).replaceAll('-', '.')} ~ ${program.endDate.substring(5).replaceAll('-', '.')} ($days일)',
                                  style: const TextStyle(
                                    fontFamily: AppTypography.fontFamily,
                                    fontSize: 16,
                                    color: Color(0xFF374151),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: <Widget>[
                                    Text(
                                      '₩${program.price}',
                                      style: const TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 16,
                                        color: Color(0xFF111827),
                                      ),
                                    ),
                                    if (spotsLeft <= 5) ...<Widget>[
                                      const SizedBox(width: 12),
                                      Text(
                                        '잔여 $spotsLeft명',
                                        style: const TextStyle(
                                          fontFamily: AppTypography.fontFamily,
                                          fontSize: 16,
                                          color: Color(0xFFDC2626),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  children: program.purpose
                                      .map((purpose) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: village.secondaryColor,
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: Text(
                                            purpose,
                                            style: TextStyle(
                                              fontFamily:
                                                  AppTypography.fontFamily,
                                              fontSize: 14,
                                              color: village.primaryColor,
                                            ),
                                          ),
                                        );
                                      })
                                      .toList(growable: false),
                                ),
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '자세히 보기 ›',
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 18,
                                      color: village.primaryColor,
                                    ),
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
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 2),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: <Widget>[
                    Text('📞', style: TextStyle(fontSize: 32)),
                    SizedBox(height: 6),
                    Text(
                      '예약이 어려우시면',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 18,
                        color: Color(0xFF374151),
                      ),
                    ),
                    Text(
                      '코디네이터에게 전화로 문의하세요',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                      ),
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

class ElderMoreUpgradeScreen extends StatelessWidget {
  const ElderMoreUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final String userName = appState.userName;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: const Color(0xFFF7F8FA),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
          child: Row(
            children: <Widget>[
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5EE),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  userName.isNotEmpty ? userName.substring(0, 1) : '김',
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 24,
                    color: Color(0xFF1B7A4B),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '$userName님',
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 24,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const Text(
                    '참가자',
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 16,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: <Widget>[
              ...const <
                    ({String emoji, String label, String desc, String? path})
                  >[
                    (
                      emoji: '👤',
                      label: '내 정보',
                      desc: '이름, 연락처 확인',
                      path: null,
                    ),
                    (emoji: '⌚', label: '기기 연결', desc: '워치 상태 확인', path: null),
                    (
                      emoji: '📞',
                      label: '도움 요청',
                      desc: '코디네이터에게 전화',
                      path: null,
                    ),
                    (
                      emoji: '❓',
                      label: '사용 방법',
                      desc: '앱 사용법 안내',
                      path: '/help',
                    ),
                  ]
                  .map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: item.path == null
                            ? null
                            : () => Navigator.pushNamed(context, item.path!),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: <Widget>[
                              Text(
                                item.emoji,
                                style: const TextStyle(fontSize: 28),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Text(
                                      item.label,
                                      style: const TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 20,
                                        color: Color(0xFF111827),
                                      ),
                                    ),
                                    Text(
                                      item.desc,
                                      style: const TextStyle(
                                        fontFamily: AppTypography.fontFamily,
                                        fontSize: 14,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: Color(0xFFD1D5DB),
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                height: 1,
                color: const Color(0xFFE5E7EB),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFBEB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Text('👴', style: TextStyle(fontSize: 28)),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '어르신 모드',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 20,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              Text(
                                '큰 글씨 · 간편 화면',
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 14,
                                  color: Color(0xFF6B7280),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            final bool next = !appState.elderMode;
                            appState.setElderMode(next);
                            if (!next) {
                              Navigator.pushNamed(context, '/');
                            }
                          },
                          borderRadius: BorderRadius.circular(999),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 64,
                            height: 36,
                            decoration: BoxDecoration(
                              color: appState.elderMode
                                  ? const Color(0xFF1B7A4B)
                                  : const Color(0xFFE5E7EB),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Align(
                              alignment: appState.elderMode
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                width: 28,
                                height: 28,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: AppShadows.card,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (appState.elderMode)
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          '현재 어르신 모드가 켜져 있어요.\n끄면 일반 화면으로 돌아갑니다.',
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 14,
                            height: 1.5,
                            color: Color(0xFF92400E),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                '컨디션노트 v1.0',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 14,
                  color: Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RadarChartCard extends StatelessWidget {
  const _RadarChartCard({
    required this.labels,
    required this.values,
    required this.color,
    this.secondaryValues,
    this.secondaryColor = const Color(0xFFD1D5DB),
    this.legendPrimary,
    this.legendSecondary,
  });

  final List<String> labels;
  final List<double> values;
  final List<double>? secondaryValues;
  final Color color;
  final Color secondaryColor;
  final String? legendPrimary;
  final String? legendSecondary;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          children: <Widget>[
            Expanded(
              child: CustomPaint(
                size: Size(constraints.maxWidth, constraints.maxHeight),
                painter: _RadarChartPainter(
                  labels: labels,
                  values: values,
                  secondaryValues: secondaryValues,
                  color: color,
                  secondaryColor: secondaryColor,
                ),
              ),
            ),
            if (legendPrimary != null || legendSecondary != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    if (legendSecondary != null) ...<Widget>[
                      Container(
                        width: 14,
                        height: 3,
                        decoration: BoxDecoration(
                          color: secondaryColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        legendSecondary!,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    if (legendPrimary != null) ...<Widget>[
                      Container(
                        width: 14,
                        height: 3,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        legendPrimary!,
                        style: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  const _RadarChartPainter({
    required this.labels,
    required this.values,
    required this.color,
    this.secondaryValues,
    this.secondaryColor = const Color(0xFFD1D5DB),
  });

  final List<String> labels;
  final List<double> values;
  final List<double>? secondaryValues;
  final Color color;
  final Color secondaryColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (labels.isEmpty || values.isEmpty) return;

    final int count = math.min(labels.length, values.length);
    final Offset center = Offset(size.width / 2, size.height / 2 - 8);
    final double radius = math.min(size.width, size.height) * 0.28;
    const int gridCount = 5;

    final Paint gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFFE5E7EB);

    final Paint primaryFill = Paint()
      ..style = PaintingStyle.fill
      ..color = color.withValues(alpha: 0.15);
    final Paint primaryStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = color;

    final Paint secondaryFill = Paint()
      ..style = PaintingStyle.fill
      ..color = secondaryColor.withValues(alpha: 0.08);
    final Paint secondaryStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = secondaryColor;

    for (int level = 1; level <= gridCount; level += 1) {
      final double t = level / gridCount;
      final Path gridPath = Path();
      for (int i = 0; i < count; i += 1) {
        final double angle = (-math.pi / 2) + (2 * math.pi * i / count);
        final Offset point = Offset(
          center.dx + math.cos(angle) * radius * t,
          center.dy + math.sin(angle) * radius * t,
        );
        if (i == 0) {
          gridPath.moveTo(point.dx, point.dy);
        } else {
          gridPath.lineTo(point.dx, point.dy);
        }
      }
      gridPath.close();
      canvas.drawPath(gridPath, gridPaint);
    }

    for (int i = 0; i < count; i += 1) {
      final double angle = (-math.pi / 2) + (2 * math.pi * i / count);
      final Offset edge = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      canvas.drawLine(center, edge, gridPaint);
    }

    if (secondaryValues != null && secondaryValues!.isNotEmpty) {
      final Path secondPath = _valuePath(
        center,
        radius,
        count,
        secondaryValues!,
      );
      canvas.drawPath(secondPath, secondaryFill);
      canvas.drawPath(secondPath, secondaryStroke);
    }

    final Path valuePath = _valuePath(center, radius, count, values);
    canvas.drawPath(valuePath, primaryFill);
    canvas.drawPath(valuePath, primaryStroke);

    final Paint dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    for (int i = 0; i < count; i += 1) {
      final double angle = (-math.pi / 2) + (2 * math.pi * i / count);
      final double normalized = (values[i].clamp(0, 100)) / 100;
      final Offset point = Offset(
        center.dx + math.cos(angle) * radius * normalized,
        center.dy + math.sin(angle) * radius * normalized,
      );
      canvas.drawCircle(point, 4.5, dotPaint);
    }

    for (int i = 0; i < count; i += 1) {
      final double angle = (-math.pi / 2) + (2 * math.pi * i / count);
      final Offset textPoint = Offset(
        center.dx + math.cos(angle) * (radius + 24),
        center.dy + math.sin(angle) * (radius + 24),
      );
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 13,
            color: Color(0xFF374151),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: 88);
      tp.paint(
        canvas,
        Offset(textPoint.dx - tp.width / 2, textPoint.dy - tp.height / 2),
      );
    }
  }

  Path _valuePath(
    Offset center,
    double radius,
    int count,
    List<double> source,
  ) {
    final Path path = Path();
    for (int i = 0; i < count; i += 1) {
      final double angle = (-math.pi / 2) + (2 * math.pi * i / count);
      final double normalized = (source[i].clamp(0, 100)) / 100;
      final Offset point = Offset(
        center.dx + math.cos(angle) * radius * normalized,
        center.dy + math.sin(angle) * radius * normalized,
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant _RadarChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.secondaryValues != secondaryValues ||
        oldDelegate.color != color ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.labels != labels;
  }
}

class _ElderSurfaceCard extends StatelessWidget {
  const _ElderSurfaceCard({required this.child, this.borderRadius = 20});

  final Widget child;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: AppShadows.card,
      ),
      child: child,
    );
  }
}

class _ElderSectionTitle extends StatelessWidget {
  const _ElderSectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 20,
          color: Color(0xFF111827),
        ),
      ),
    );
  }
}

class _AIDetailLine extends StatelessWidget {
  const _AIDetailLine({
    required this.emoji,
    required this.title,
    required this.text,
  });

  final String emoji;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    color: Color(0xFF1B7A4B),
                  ),
                ),
                Text(
                  text,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    height: 1.6,
                    color: Color(0xFF374151),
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

class _WaterCup extends StatelessWidget {
  const _WaterCup({required this.percent, required this.color});

  final double percent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final double normalized = percent.clamp(0, 100) / 100;
    final double fillHeight = math.max(4, 56 * normalized);
    return Container(
      width: 44,
      height: 64,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(4),
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(2),
          topRight: Radius.circular(2),
          bottomLeft: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: fillHeight,
              child: Container(color: color.withValues(alpha: 0.30)),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: fillHeight * 0.7,
              child: Container(color: color.withValues(alpha: 0.50)),
            ),
            Center(
              child: Text(
                '${percent.round()}',
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _ElderVideoCategory { exercise, brain, mood, meal }

class _ElderVideoCategoryInfo {
  const _ElderVideoCategoryInfo({
    required this.category,
    required this.label,
    required this.emoji,
    required this.color,
    required this.bg,
  });

  final _ElderVideoCategory category;
  final String label;
  final String emoji;
  final Color color;
  final Color bg;
}

class _ElderVideoItem {
  const _ElderVideoItem({
    required this.id,
    required this.title,
    required this.channel,
    required this.duration,
    required this.youtubeId,
    required this.category,
    required this.reason,
  });

  final String id;
  final String title;
  final String channel;
  final String duration;
  final String youtubeId;
  final _ElderVideoCategory category;
  final String reason;
}

class _ElderStatusItem {
  const _ElderStatusItem({
    required this.key,
    required this.score,
    required this.label,
    required this.emoji,
    required this.desc,
    required this.metaphor,
  });

  final String key;
  final int score;
  final String label;
  final String emoji;
  final String desc;
  final String metaphor;
}

class _ElderTodoItem {
  const _ElderTodoItem({
    required this.emoji,
    required this.label,
    required this.done,
    required this.time,
  });

  final String emoji;
  final String label;
  final bool done;
  final String time;
}

class _ElderStepConfig {
  const _ElderStepConfig({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.options,
    this.followUp,
  });

  final String key;
  final String title;
  final String subtitle;
  final String emoji;
  final List<_ElderStepOption> options;
  final _ElderFollowUpConfig? followUp;
}

class _ElderStepOption {
  const _ElderStepOption({
    required this.emoji,
    required this.label,
    required this.value,
    required this.color,
    required this.bg,
    required this.score,
  });

  final String emoji;
  final String label;
  final String value;
  final Color color;
  final Color bg;
  final int score;
}

enum _FollowUpType { slider, select }

class _ElderFollowUpConfig {
  const _ElderFollowUpConfig({
    required this.question,
    required this.type,
    this.options,
    this.sliderMin,
    this.sliderMax,
    this.sliderUnit,
    this.sliderLabels,
  });

  final String question;
  final _FollowUpType type;
  final List<_ElderFollowUpOption>? options;
  final double? sliderMin;
  final double? sliderMax;
  final String? sliderUnit;
  final List<String>? sliderLabels;
}

class _ElderFollowUpOption {
  const _ElderFollowUpOption({
    required this.emoji,
    required this.label,
    required this.value,
  });

  final String emoji;
  final String label;
  final String value;
}

class _ElderAnswer {
  const _ElderAnswer({
    required this.main,
    required this.score,
    this.followUp,
    this.sliderValue = 6,
  });

  final String main;
  final String? followUp;
  final double score;
  final double sliderValue;

  _ElderAnswer copyWith({
    String? main,
    String? followUp,
    double? score,
    double? sliderValue,
  }) {
    return _ElderAnswer(
      main: main ?? this.main,
      followUp: followUp ?? this.followUp,
      score: score ?? this.score,
      sliderValue: sliderValue ?? this.sliderValue,
    );
  }
}

class _ElderWeeklyCompareItem {
  const _ElderWeeklyCompareItem({
    required this.label,
    required this.thisWeek,
    required this.lastWeek,
  });

  final String label;
  final int thisWeek;
  final int lastWeek;
}

class _ElderCategoryDetail {
  const _ElderCategoryDetail({
    required this.key,
    required this.emoji,
    required this.label,
    required this.thisWeek,
    required this.lastWeek,
    required this.color,
    required this.bg,
    required this.metaphorGood,
    required this.metaphorNormal,
    required this.metaphorBad,
    required this.details,
    required this.tip,
  });

  final String key;
  final String emoji;
  final String label;
  final int thisWeek;
  final int lastWeek;
  final Color color;
  final Color bg;
  final String metaphorGood;
  final String metaphorNormal;
  final String metaphorBad;
  final List<String> details;
  final String tip;
}

class _ElderDailyCheck {
  const _ElderDailyCheck({
    required this.day,
    required this.emoji,
    required this.score,
    required this.mood,
    required this.sleep,
    required this.body,
    required this.appetite,
    required this.social,
    required this.brain,
  });

  final String day;
  final String emoji;
  final int score;
  final String mood;
  final String sleep;
  final String body;
  final String appetite;
  final String social;
  final String brain;
}
