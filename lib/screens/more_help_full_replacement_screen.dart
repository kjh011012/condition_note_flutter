import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';

const String _moreNotificationMapKey = 'more.notifications';
const String _helpFaqCategoryKey = 'help.faq.category';
const String _helpFaqOpenIndexKey = 'help.faq.openIndex';

class _MoreMenuItem {
  const _MoreMenuItem({
    required this.icon,
    required this.label,
    required this.desc,
    this.action,
  });

  final IconData icon;
  final String label;
  final String desc;
  final String? action;
}

class _HelpFaqItem {
  const _HelpFaqItem({
    required this.question,
    required this.answer,
    required this.icon,
    required this.category,
  });

  final String question;
  final String answer;
  final IconData icon;
  final String category;
}

class MoreFullReplacementScreen extends StatefulWidget {
  const MoreFullReplacementScreen({super.key});

  @override
  State<MoreFullReplacementScreen> createState() =>
      _MoreFullReplacementScreenState();
}

class _MoreFullReplacementScreenState extends State<MoreFullReplacementScreen> {
  bool _loaded = false;
  bool _showModeSheet = false;
  final Map<String, bool> _notifications = <String, bool>{
    'bedtime': true,
    'walk': false,
    'evening': true,
    'weekly': true,
  };

  static const List<_MoreMenuItem> _menuItems = <_MoreMenuItem>[
    _MoreMenuItem(
      icon: Icons.person_outline,
      label: '내 계정',
      desc: '프로필, 로그인 정보',
    ),
    _MoreMenuItem(
      icon: Icons.calendar_today_outlined,
      label: '내 예약',
      desc: '캠프 예약 내역 확인',
    ),
    _MoreMenuItem(
      icon: Icons.watch_outlined,
      label: '기기 연결',
      desc: '워치, 현장 기기 상태 확인',
    ),
    _MoreMenuItem(
      icon: Icons.notifications_none,
      label: '알림 설정',
      desc: '취침, 산책, 체크 알림 관리',
      action: 'notify',
    ),
    _MoreMenuItem(
      icon: Icons.share_outlined,
      label: '공유 설정',
      desc: '보호자 공유 범위 관리',
    ),
    _MoreMenuItem(
      icon: Icons.storage_outlined,
      label: '내 데이터',
      desc: '수집 데이터 확인 · 내보내기 · 삭제',
    ),
    _MoreMenuItem(
      icon: Icons.accessibility_new_outlined,
      label: '접근성',
      desc: '어르신 모드 (큰 글씨 · 간편 화면)',
      action: 'access',
    ),
    _MoreMenuItem(
      icon: Icons.favorite_border,
      label: '도움 받기',
      desc: '긴급 도움 · 센터 안내 · 자주 묻는 질문',
      action: 'help',
    ),
    _MoreMenuItem(
      icon: Icons.chat_bubble_outline,
      label: '문의하기',
      desc: '궁금한 점을 물어보세요',
    ),
  ];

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
        _MoreSurface(
          child: InkWell(
            onTap: () => setState(() => _showModeSheet = !_showModeSheet),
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
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '현재: $modeLabel',
                        style: AppTypography.title15.copyWith(
                          color: AppColors.foreground,
                        ),
                      ),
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
        if (_showModeSheet) ...<Widget>[
          const SizedBox(height: 8),
          _MoreSurface(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('모드 전환', style: AppTypography.title15),
                const SizedBox(height: 8),
                ...<UserMode>[
                  UserMode.participant,
                  UserMode.guardian,
                  UserMode.coordinator,
                  UserMode.admin,
                ].map((UserMode mode) {
                  final bool selected = appState.mode == mode;
                  final String label = switch (mode) {
                    UserMode.participant => '참가자',
                    UserMode.guardian => '보호자',
                    UserMode.coordinator => '코디네이터',
                    UserMode.admin => '관리자',
                    _ => '참가자',
                  };
                  final String desc = switch (mode) {
                    UserMode.participant => '기록 · 추천 · 리포트 · 캠프 예약',
                    UserMode.guardian => '오늘 요약 · 리포트 확인 (읽기 전용)',
                    UserMode.coordinator => '기기 입력 · 출석 · 놀이체크 진행',
                    UserMode.admin => '프로그램 · 식단 · 숙소 · 운영 총괄',
                    _ => '기록 · 추천 · 리포트 · 캠프 예약',
                  };
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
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
                        setState(() => _showModeSheet = false);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.secondary
                              : AppColors.background,
                          borderRadius: BorderRadius.circular(AppRadii.r12),
                          border: selected
                              ? Border.all(color: AppColors.primary)
                              : null,
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: <Widget>[
                            Icon(
                              switch (mode) {
                                UserMode.participant => Icons.person,
                                UserMode.guardian => Icons.shield_outlined,
                                UserMode.coordinator => Icons.checklist,
                                UserMode.admin => Icons.settings,
                                _ => Icons.person,
                              },
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.mutedForeground,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    label,
                                    style: AppTypography.body14.copyWith(
                                      color: selected
                                          ? AppColors.primary
                                          : const Color(0xFF374151),
                                    ),
                                  ),
                                  Text(
                                    desc,
                                    style: AppTypography.body11.copyWith(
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
              ],
            ),
          ),
        ],
        const SizedBox(height: 8),
        ..._menuItems.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _MoreSurface(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(item.icon, color: AppColors.mutedForeground),
                title: Text(
                  item.label,
                  style: AppTypography.body14.copyWith(
                    color: AppColors.foreground,
                  ),
                ),
                subtitle: Text(
                  item.desc,
                  style: AppTypography.body12.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFD1D5DB),
                ),
                onTap: () {
                  if (item.action == 'notify') {
                    _openNotifySheet();
                    return;
                  }
                  if (item.action == 'access') {
                    _openAccessibilitySheet();
                    return;
                  }
                  if (item.action == 'help') {
                    Navigator.pushNamed(context, '/help');
                  }
                },
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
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
        _MoreSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '개발자 도구',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFFD1D5DB),
                ),
              ),
              const SizedBox(height: 6),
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
                  'label': '17 · JSON 룰셋 (복사용)',
                  'path': '/library/ai-reco-json',
                },
              ].map((item) {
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
                    color: Color(0xFFD1D5DB),
                  ),
                  onTap: () => Navigator.pushNamed(context, item['path']!),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _openNotifySheet() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext modalContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '알림 설정',
                      style: AppTypography.h2.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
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
                        'desc': '하루 마무리 마음 체크 알림',
                      },
                      <String, String>{
                        'key': 'weekly',
                        'title': '주간 리포트 알림',
                        'desc': '이번 주 리듬 요약 알림',
                      },
                    ].map((item) {
                      final String key = item['key']!;
                      return SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          item['title']!,
                          style: AppTypography.body14,
                        ),
                        subtitle: Text(
                          item['desc']!,
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                        value: _notifications[key]!,
                        onChanged: (bool value) {
                          setState(() => _notifications[key] = value);
                          setSheetState(() {});
                        },
                      );
                    }),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        _persist();
                        Navigator.pop(modalContext);
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('확인'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openAccessibilitySheet() async {
    final AppState appState = AppStateScope.of(context);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext modalContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '접근성 설정',
                      style: AppTypography.h2.copyWith(
                        color: AppColors.foreground,
                      ),
                    ),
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
                        setSheetState(() {});
                      },
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        _persist();
                        Navigator.pop(modalContext);
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('확인'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class HelpFullReplacementScreen extends StatefulWidget {
  const HelpFullReplacementScreen({super.key});

  @override
  State<HelpFullReplacementScreen> createState() =>
      _HelpFullReplacementScreenState();
}

class _HelpFullReplacementScreenState extends State<HelpFullReplacementScreen> {
  bool _loaded = false;
  String _category = 'all';
  int? _openFaq;

  static const List<_HelpFaqItem> _faqItems = <_HelpFaqItem>[
    _HelpFaqItem(
      question: '이 앱은 의료 진단 도구인가요?',
      answer:
          '아니요. 컨디션노트는 의료 진단을 하지 않습니다. 생활 속 상태 변화를 점검하고 필요할 때 전문 기관 연결을 돕는 앱입니다.',
      icon: Icons.shield_outlined,
      category: 'diagnosis',
    ),
    _HelpFaqItem(
      question: '"두뇌 컨디션", "마음 에너지"는 무슨 뜻인가요?',
      answer:
          '놀이형 과제와 자기점검을 기반으로 오늘의 상태를 가볍게 확인하는 지표입니다. 특정 질환 진단 의미로 해석하지 않습니다.',
      icon: Icons.help_outline,
      category: 'diagnosis',
    ),
    _HelpFaqItem(
      question: '스트레스 측정 결과가 높게 나왔어요. 병원에 가야 하나요?',
      answer:
          '한 번의 높은 수치가 바로 질환을 의미하지는 않습니다. 지속적으로 높게 나온다면 보건소나 전문 기관 상담을 권장합니다.',
      icon: Icons.warning_amber_outlined,
      category: 'diagnosis',
    ),
    _HelpFaqItem(
      question: '내 데이터는 어디에 저장되나요?',
      answer: '기본적으로 데이터는 기기 내에 저장되며, 보호자 공유/리포트 전송은 동의 범위에서만 반영됩니다.',
      icon: Icons.storage_outlined,
      category: 'data',
    ),
    _HelpFaqItem(
      question: '보호자에게 어떤 정보가 공유되나요?',
      answer: '보호자 모드에는 오늘 요약과 위험 알림 위주로 공유되며, 상세 민감 정보는 공유되지 않습니다.',
      icon: Icons.shield_outlined,
      category: 'data',
    ),
    _HelpFaqItem(
      question: '유튜브 영상은 왜 추천해 주나요?',
      answer: '명상, 스트레칭, 호흡법 등 공개 콘텐츠를 상태 기반 활동으로 연결하기 위해 추천합니다.',
      icon: Icons.ondemand_video_outlined,
      category: 'youtube',
    ),
    _HelpFaqItem(
      question: '유튜브 추천에 개인정보가 사용되나요?',
      answer: '아니요. 추천은 키워드 기반이며 개인 시청 기록이나 계정 정보는 사용하지 않습니다.',
      icon: Icons.ondemand_video_outlined,
      category: 'youtube',
    ),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final AppState appState = AppStateScope.of(context);
    final Object? category = appState.readMemory(_helpFaqCategoryKey);
    final Object? openIndex = appState.readMemory(_helpFaqOpenIndexKey);
    if (category is String) _category = category;
    if (openIndex is int) _openFaq = openIndex;
  }

  void _persist() {
    final AppState appState = AppStateScope.of(context);
    appState.writeMemory(_helpFaqCategoryKey, _category);
    appState.writeMemory(_helpFaqOpenIndexKey, _openFaq);
  }

  Future<void> _confirmCall(String title, String phone) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: Text('$phone 번호로 연결할까요?'),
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

  @override
  Widget build(BuildContext context) {
    final List<_HelpFaqItem> filtered = _faqItems.where((item) {
      return _category == 'all' || item.category == _category;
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
              '도움 받기',
              style: AppTypography.h2.copyWith(color: AppColors.foreground),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(AppRadii.r16),
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.favorite,
                    size: 18,
                    color: Color(0xFFDC2626),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '긴급 도움',
                    style: AppTypography.title16.copyWith(
                      color: const Color(0xFF991B1B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '지금 힘들거나 위험하다고 느끼시면 아래 버튼으로 바로 연결할 수 있어요.',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFF7F1D1D),
                ),
              ),
              const SizedBox(height: 8),
              _helpCallButton(
                '자살예방상담전화',
                '24시간 · 무료',
                '109',
                () => _confirmCall('24시간 도움 연결', '109'),
              ),
              const SizedBox(height: 6),
              _helpCallButton(
                '정신건강 위기상담',
                '24시간 · 무료',
                '1577-0199',
                () => _confirmCall('정신건강 위기상담', '1577-0199'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _MoreSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.apartment,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 6),
                  Text('가까운 센터 안내', style: AppTypography.title16),
                ],
              ),
              const SizedBox(height: 6),
              ...const <Map<String, String>>[
                <String, String>{
                  'label': '보건소',
                  'phone': '1339',
                  'desc': '건강검진 · 만성질환',
                },
                <String, String>{
                  'label': '정신건강복지센터',
                  'phone': '1577-0199',
                  'desc': '심리 상담 · 위기 지원',
                },
                <String, String>{
                  'label': '치매안심센터',
                  'phone': '1899-9988',
                  'desc': '조기 선별 · 인지훈련',
                },
              ].map((center) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: InkWell(
                    onTap: () =>
                        _confirmCall('${center['label']} 연결', center['phone']!),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(AppRadii.r12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: Row(
                        children: <Widget>[
                          const Icon(
                            Icons.phone,
                            size: 16,
                            color: AppColors.mutedForeground,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  center['label']!,
                                  style: AppTypography.body14.copyWith(
                                    color: const Color(0xFF374151),
                                  ),
                                ),
                                Text(
                                  center['desc']!,
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            center['phone']!,
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              OutlinedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/referral/categories'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                ),
                child: const Text('기관 상세 안내 보기'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _MoreSurface(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(
                    Icons.help_outline,
                    size: 18,
                    color: AppColors.mutedForeground,
                  ),
                  const SizedBox(width: 6),
                  Text('자주 묻는 질문', style: AppTypography.title16),
                ],
              ),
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
                    ].map((tab) {
                      return ChoiceChip(
                        label: Text(tab['label']!),
                        selected: _category == tab['key'],
                        onSelected: (_) {
                          setState(() => _category = tab['key']!);
                          _persist();
                        },
                      );
                    }).toList(),
              ),
              const SizedBox(height: 8),
              ...filtered.asMap().entries.map((entry) {
                final int idx = entry.key;
                final _HelpFaqItem faq = entry.value;
                final bool open = _openFaq == idx;
                return Column(
                  children: <Widget>[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        faq.icon,
                        size: 16,
                        color: AppColors.mutedForeground,
                      ),
                      title: Text(
                        faq.question,
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF374151),
                        ),
                      ),
                      trailing: Icon(
                        open ? Icons.expand_less : Icons.expand_more,
                        color: const Color(0xFF9CA3AF),
                      ),
                      onTap: () {
                        setState(() => _openFaq = open ? null : idx);
                        _persist();
                      },
                    ),
                    if (open)
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 44,
                          right: 8,
                          bottom: 8,
                        ),
                        child: Text(
                          faq.answer,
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
        _MoreSurface(
          child: Column(
            children: <Widget>[
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                ),
                title: const Text('연결 확인 (Follow-up)'),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFD1D5DB),
                ),
                onTap: () =>
                    Navigator.pushNamed(context, '/referral/follow-up'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.description_outlined,
                  color: AppColors.primary,
                ),
                title: const Text('방문 전 준비물 체크'),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFFD1D5DB),
                ),
                onTap: () =>
                    Navigator.pushNamed(context, '/referral/pre-visit'),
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Icon(
                Icons.shield_outlined,
                size: 14,
                color: Color(0xFF9CA3AF),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '이 앱은 진단·치료를 하지 않습니다. 리포트 제공, 경로 제안, 연결 지원이 핵심이에요.',
                  style: AppTypography.body12.copyWith(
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

  Widget _helpCallButton(
    String label,
    String desc,
    String phone,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadii.r14),
          boxShadow: AppShadows.card,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFFFEE2E2),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.phone,
                size: 16,
                color: Color(0xFFDC2626),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label,
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                  Text(
                    desc,
                    style: AppTypography.body11.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              phone,
              style: AppTypography.title16.copyWith(
                color: const Color(0xFFDC2626),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreSurface extends StatelessWidget {
  const _MoreSurface({required this.child});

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
