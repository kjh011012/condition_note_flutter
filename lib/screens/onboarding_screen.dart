import 'dart:async';

import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';
import '../components/lucide_icon.dart';

enum _OnboardingStep { splash, onboarding, role, goal, preference, consent }

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  _OnboardingStep _step = _OnboardingStep.splash;
  int _slideIndex = 0;
  UserMode _selectedRole = UserMode.participant;
  String _selectedGoal = 'daily';
  final Set<String> _selectedTopics = <String>{'sleep', 'stress'};
  String _intensity = 'light';
  Timer? _splashTimer;

  final Map<String, bool> _notifications = <String, bool>{
    'bedtime': true,
    'walk': false,
    'evening': true,
    'weekly': true,
  };

  final Map<String, bool> _consents = <String, bool>{
    'required': false,
    'share': false,
    'stats': false,
    'youtube': false,
  };

  static const List<Map<String, String>> _slides = <Map<String, String>>[
    <String, String>{
      'image':
          'https://images.unsplash.com/photo-1762539683985-de22c1e2358f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmb3Jlc3QlMjBwYXRoJTIwbW9ybmluZyUyMHdhbGslMjBuYXR1cmV8ZW58MXx8fHwxNzcyMjU0NzgxfDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      'title': '내 상태를 숫자로 확인해요',
    },
    <String, String>{
      'image':
          'https://images.unsplash.com/photo-1600738980154-ed57c58234b9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtZWRpdGF0aW9uJTIwcGVhY2VmdWwlMjBuYXR1cmUlMjBzdW5saWdodHxlbnwxfHx8fDE3NzIyNTQ3ODF8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      'title': '2~7일 동안 회복 과정을 기록해요',
    },
    <String, String>{
      'image':
          'https://images.unsplash.com/photo-1759485186252-335429d617f6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjb21tdW5pdHklMjBnYXRoZXJpbmclMjBvdXRkb29yJTIwd2FybXxlbnwxfHx8fDE3NzIyNTQ3ODJ8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      'title': '필요하면 가까운 기관으로 연결해요',
    },
  ];

  @override
  void initState() {
    super.initState();
    _splashTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _step = _OnboardingStep.onboarding);
    });
  }

  @override
  void dispose() {
    _splashTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: switch (_step) {
          _OnboardingStep.splash => _buildSplash(),
          _OnboardingStep.onboarding => _buildSlides(),
          _OnboardingStep.role => _buildRole(),
          _OnboardingStep.goal => _buildGoal(),
          _OnboardingStep.preference => _buildPreference(),
          _OnboardingStep.consent => _buildConsent(),
        },
      ),
    );
  }

  Widget _buildSplash() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5EE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: LucideIcon(
                reactName: 'Leaf',
                size: 40,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '컨디션노트',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Condition Note',
            style: AppTypography.body13.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List<Widget>.generate(3, (int i) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: _pulseDot(delayMs: i * 300),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _pulseDot({required int delayMs}) {
    final double opacity = 0.7 + ((delayMs % 600) / 2000);
    return Opacity(
      opacity: opacity,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _buildSlides() {
    final Map<String, String> slide = _slides[_slideIndex];

    return Column(
      children: <Widget>[
        Expanded(
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: Image.network(
                  slide['image']!,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) => Container(color: const Color(0xFFE5E7EB)),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 80,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[Color(0x00FFFFFF), Colors.white],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                slide['title']!,
                style: const TextStyle(
                  fontFamily: 'Pretendard',
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '진단이 아닌 생활 상태 점검입니다.',
                style: AppTypography.body14.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: List<Widget>.generate(_slides.length, (int i) {
                  final bool active = i == _slideIndex;
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: active ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.primary
                          : const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () =>
                            setState(() => _step = _OnboardingStep.role),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          foregroundColor: AppColors.mutedForeground,
                        ),
                        child: const Text('건너뛰기'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_slideIndex < _slides.length - 1) {
                            setState(() => _slideIndex += 1);
                          } else {
                            setState(() => _step = _OnboardingStep.role);
                          }
                        },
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
                            Text('다음'),
                            SizedBox(width: 4),
                            Icon(Icons.chevron_right, size: 16),
                          ],
                        ),
                      ),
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

  Widget _buildRole() {
    const List<Map<String, String>> roles = <Map<String, String>>[
      <String, String>{
        'key': 'participant',
        'icon': 'User',
        'label': '참가자',
        'desc': '기록, 추천, 리포트, 캠프 예약',
      },
      <String, String>{
        'key': 'guardian',
        'icon': 'Shield',
        'label': '보호자',
        'desc': '오늘 요약 + 리포트만 확인 (읽기 전용)',
      },
      <String, String>{
        'key': 'coordinator',
        'icon': 'ClipboardList',
        'label': '코디네이터',
        'desc': '기기 입력, 출석, 놀이체크 진행',
      },
      <String, String>{
        'key': 'admin',
        'icon': 'Settings',
        'label': '관리자',
        'desc': '프로그램, 식단, 숙소 운영 총괄',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '어떤 역할로 사용하시나요?',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '나중에 더보기에서 변경할 수 있어요.',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: roles.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 12),
              itemBuilder: (BuildContext context, int index) {
                final Map<String, String> role = roles[index];
                final UserMode roleMode = _modeFromKey(role['key']!);
                final bool selected = _selectedRole == roleMode;
                return InkWell(
                  onTap: () => setState(() => _selectedRole = roleMode),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFE8F5EE) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : const Color(0xFFE5E7EB),
                        width: 2,
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: <Widget>[
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: LucideIcon(
                              reactName: role['icon']!,
                              size: 24,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF6B7280),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                role['label']!,
                                style: AppTypography.title16,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                role['desc']!,
                                style: AppTypography.body13.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          _primaryButton(
            '다음',
            () => setState(() => _step = _OnboardingStep.goal),
          ),
        ],
      ),
    );
  }

  Widget _buildGoal() {
    const List<Map<String, String>> goals = <Map<String, String>>[
      <String, String>{
        'key': 'daily',
        'icon': 'Watch',
        'label': '일상 리듬 관리 시작',
        'desc': '워치로 수면/활동을 기록하고 추천을 받아요',
      },
      <String, String>{
        'key': 'camp_active',
        'icon': 'Calendar',
        'label': '캠프 참여 중',
        'desc': '진행 중인 캠프 일정을 불러와요',
      },
      <String, String>{
        'key': 'camp_explore',
        'icon': 'Footprints',
        'label': '캠프 찾고 예약하기',
        'desc': '나에게 맞는 캠프를 찾아보세요',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '어떻게 시작할까요?',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '목적에 따라 홈 화면이 달라져요.',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: goals.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 12),
              itemBuilder: (BuildContext context, int index) {
                final Map<String, String> goal = goals[index];
                final bool selected = _selectedGoal == goal['key'];
                return InkWell(
                  onTap: () => setState(() => _selectedGoal = goal['key']!),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFE8F5EE) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : const Color(0xFFE5E7EB),
                        width: 2,
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: <Widget>[
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Center(
                            child: LucideIcon(
                              reactName: goal['icon']!,
                              size: 24,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF6B7280),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                goal['label']!,
                                style: AppTypography.title16,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                goal['desc']!,
                                style: AppTypography.body13.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          _primaryButton(
            '다음',
            () => setState(() => _step = _OnboardingStep.preference),
          ),
        ],
      ),
    );
  }

  Widget _buildPreference() {
    const List<Map<String, String>> topics = <Map<String, String>>[
      <String, String>{'key': 'sleep', 'icon': 'Moon', 'label': '수면 리듬'},
      <String, String>{'key': 'stress', 'icon': 'Wind', 'label': '스트레스 완화'},
      <String, String>{
        'key': 'exercise',
        'icon': 'Dumbbell',
        'label': '가벼운 운동',
      },
      <String, String>{'key': 'mind', 'icon': 'Heart', 'label': '마음 안정'},
      <String, String>{'key': 'food', 'icon': 'Utensils', 'label': '식단'},
    ];

    const List<Map<String, String>> notificationItems = <Map<String, String>>[
      <String, String>{'key': 'bedtime', 'icon': 'Moon', 'label': '취침 루틴 알림'},
      <String, String>{
        'key': 'walk',
        'icon': 'Footprints',
        'label': '아침 산책 리마인드',
      },
      <String, String>{'key': 'evening', 'icon': 'Heart', 'label': '저녁 마음 체크'},
      <String, String>{'key': 'weekly', 'icon': 'Bell', 'label': '주간 리포트 알림'},
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '추천을 맞춤 설정해요',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '관심 있는 영역을 골라주세요.',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: <Widget>[
                Text(
                  '관심 분야 (복수 선택)',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: topics.map((Map<String, String> topic) {
                    final bool selected = _selectedTopics.contains(
                      topic['key'],
                    );
                    return TextButton(
                      onPressed: () {
                        setState(() {
                          if (selected) {
                            _selectedTopics.remove(topic['key']);
                          } else {
                            _selectedTopics.add(topic['key']!);
                          }
                        });
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        backgroundColor: selected
                            ? const Color(0xFFE8F5EE)
                            : Colors.white,
                        foregroundColor: selected
                            ? AppColors.primary
                            : const Color(0xFF6B7280),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                          side: BorderSide(
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFFE5E7EB),
                            width: 2,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          LucideIcon(
                            reactName: topic['icon']!,
                            size: 16,
                            color: selected
                                ? AppColors.primary
                                : const Color(0xFF6B7280),
                          ),
                          const SizedBox(width: 6),
                          Text(topic['label']!, style: AppTypography.body14),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                Text(
                  '선호 강도',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    _intensityCard('light', '가벼움', '5~10분 위주'),
                    const SizedBox(width: 10),
                    _intensityCard('moderate', '보통', '15~30분 위주'),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  '알림 설정 (선택)',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 8),
                ...notificationItems.map((Map<String, String> item) {
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFEEF1F4)),
                      ),
                    ),
                    child: Row(
                      children: <Widget>[
                        LucideIcon(
                          reactName: item['icon']!,
                          size: 16,
                          color: const Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item['label']!,
                            style: AppTypography.body14.copyWith(
                              color: const Color(0xFF374151),
                            ),
                          ),
                        ),
                        Switch(
                          value: _notifications[item['key']] ?? false,
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.primary,
                          inactiveThumbColor: Colors.white,
                          inactiveTrackColor: const Color(0xFFE5E7EB),
                          onChanged: (bool value) {
                            setState(
                              () => _notifications[item['key']!] = value,
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _primaryButton(
            '다음',
            () => setState(() => _step = _OnboardingStep.consent),
          ),
        ],
      ),
    );
  }

  Widget _buildConsent() {
    const List<Map<String, String>> items = <Map<String, String>>[
      <String, String>{
        'key': 'required',
        'label': '서비스 운영 필수',
        'tag': '필수',
        'desc': '앱 이용을 위해 반드시 필요합니다.',
      },
      <String, String>{
        'key': 'share',
        'label': '리포트 공유 (보호자 등)',
        'tag': '선택',
        'desc': '보호자에게 요약 리포트를 공유합니다.',
      },
      <String, String>{
        'key': 'stats',
        'label': '익명 통계 제공',
        'tag': '선택',
        'desc': '정부/지자체 협력용 익명 통계입니다.',
      },
      <String, String>{
        'key': 'youtube',
        'label': '유튜브 추천',
        'tag': '선택',
        'desc': '외부 콘텐츠 추천을 활성화합니다.',
      },
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '동의 사항',
            style: TextStyle(
              fontFamily: 'Pretendard',
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '필요한 동의를 확인해주세요.',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int index) {
                final Map<String, String> item = items[index];
                final bool enabled = _consents[item['key']] ?? false;
                final bool required = item['tag'] == '필수';

                return Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Flexible(
                                  child: Text(
                                    item['label']!,
                                    style: AppTypography.title15,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  decoration: BoxDecoration(
                                    color: required
                                        ? const Color(0xFFFEE2E2)
                                        : const Color(0xFFEEF1F4),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  child: Text(
                                    item['tag']!,
                                    style: AppTypography.body11.copyWith(
                                      color: required
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFF6B7280),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item['desc']!,
                              style: AppTypography.body12.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Switch(
                        value: enabled,
                        activeThumbColor: Colors.white,
                        activeTrackColor: AppColors.primary,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xFFE5E7EB),
                        onChanged: (bool value) =>
                            setState(() => _consents[item['key']!] = value),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: (_consents['required'] ?? false)
                  ? _finishOnboarding
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: const Color(0xFFE5E7EB),
                disabledForegroundColor: const Color(0xFF9CA3AF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('동의하고 시작'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _intensityCard(String key, String label, String desc) {
    final bool selected = _intensity == key;
    return Expanded(
      child: TextButton(
        onPressed: () => setState(() => _intensity = key),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(14),
          backgroundColor: selected ? const Color(0xFFE8F5EE) : Colors.white,
          foregroundColor: selected
              ? AppColors.primary
              : const Color(0xFF374151),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: selected ? AppColors.primary : const Color(0xFFE5E7EB),
              width: 2,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Pretendard',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.primary : const Color(0xFF374151),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              desc,
              style: AppTypography.body12.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _primaryButton(String label, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(label),
      ),
    );
  }

  UserMode _modeFromKey(String key) {
    switch (key) {
      case 'guardian':
        return UserMode.guardian;
      case 'coordinator':
        return UserMode.coordinator;
      case 'admin':
        return UserMode.admin;
      default:
        return UserMode.participant;
    }
  }

  void _finishOnboarding() {
    final AppState appState = AppStateScope.of(context);
    appState.setMode(_selectedRole);
    appState.writeMemory('onboarding.goal', _selectedGoal);
    appState.writeMemory('onboarding.topics', _selectedTopics.toList());
    appState.writeMemory('onboarding.intensity', _intensity);
    appState.writeMemory('onboarding.notifications', <String, bool>{
      ..._notifications,
    });
    appState.writeMemory('onboarding.consents', <String, bool>{..._consents});
    final String target = switch (_selectedRole) {
      UserMode.participant => '/',
      UserMode.guardian => '/guardian',
      UserMode.coordinator => '/coord',
      UserMode.admin => '/admin',
      UserMode.elder => '/elder',
    };
    Navigator.pushNamed(context, target);
  }
}
