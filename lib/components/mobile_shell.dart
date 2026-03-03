import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';
import 'lucide_icon.dart';

class MobileShell extends StatefulWidget {
  const MobileShell({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath;
  final Widget child;

  @override
  State<MobileShell> createState() => _MobileShellState();
}

class _MobileShellState extends State<MobileShell> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncModeWithPath();
  }

  @override
  void didUpdateWidget(covariant MobileShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentPath != widget.currentPath) {
      _syncModeWithPath();
    }
  }

  void _syncModeWithPath() {
    final ModalRoute<dynamic>? route = ModalRoute.of(context);
    if (route != null && route.isCurrent == false) {
      return;
    }

    final AppState appState = AppStateScope.of(context);
    final UserMode targetMode = _resolveModeFromPath(widget.currentPath);
    final bool shouldEnableElder = targetMode == UserMode.elder;

    if (appState.mode == targetMode &&
        appState.elderMode == shouldEnableElder) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final AppState state = AppStateScope.of(context);
      if (state.elderMode != shouldEnableElder) {
        state.setElderMode(shouldEnableElder);
      }
      if (state.mode != targetMode) {
        state.setMode(targetMode);
      }
    });
  }

  UserMode _resolveModeFromPath(String path) {
    if (path.startsWith('/elder')) return UserMode.elder;
    if (path.startsWith('/guardian')) return UserMode.guardian;
    if (path.startsWith('/coord')) return UserMode.coordinator;
    if (path.startsWith('/admin')) return UserMode.admin;
    return UserMode.participant;
  }

  @override
  Widget build(BuildContext context) {
    final _ShellConfig config = _resolveShellConfig(widget.currentPath);
    final MediaQueryData mediaQuery = MediaQuery.of(context);
    final double bottomInset = mediaQuery.viewPadding.bottom;
    final double contentBottomPadding = config.bottomTabHeight + bottomInset;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: <Widget>[
          Center(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.shellMaxWidth,
              ),
              color: AppColors.background,
              child: SafeArea(
                top: true,
                bottom: false,
                child: Column(
                  children: <Widget>[
                    if (config.topBanner != null)
                      _TopBanner(spec: config.topBanner!),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: contentBottomPadding),
                        child: widget.child,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: _BottomTabs(
                config: config,
                currentPath: widget.currentPath,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomTabs extends StatelessWidget {
  const _BottomTabs({required this.config, required this.currentPath});

  final _ShellConfig config;
  final String currentPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: config.bottomTabHeight,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.shellMaxWidth),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: config.tabs
                  .map((_TabSpec tab) {
                    final bool active = _isActiveTab(tab);
                    return Expanded(
                      child: InkWell(
                        onTap: () {
                          if (currentPath == tab.path) return;
                          Navigator.pushNamed(context, tab.path);
                        },
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Padding(
                                padding: config.iconPadding,
                                child: LucideIcon(
                                  reactName: tab.icon,
                                  size: config.iconSize,
                                  color: active
                                      ? config.activeColor
                                      : AppColors.mutedForeground,
                                ),
                              ),
                              SizedBox(height: config.tabGap),
                              Text(
                                tab.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.body10.copyWith(
                                  fontSize: config.labelFontSize,
                                  color: active
                                      ? config.activeColor
                                      : AppColors.mutedForeground,
                                  fontWeight: active
                                      ? FontWeight.w600
                                      : FontWeight.w500,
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
        ),
      ),
    );
  }

  bool _isActiveTab(_TabSpec tab) {
    if (tab.exact) return currentPath == tab.path;
    if (tab.path == '/') return currentPath == '/';
    return currentPath.startsWith(tab.path);
  }
}

_ShellConfig _resolveShellConfig(String path) {
  if (path.startsWith('/guardian')) {
    return _ShellConfig(
      activeColor: const Color(0xFFEA580C),
      activeSurface: const Color(0xFFFFF1E8),
      tabs: const <_TabSpec>[
        _TabSpec(path: '/guardian', label: '홈', icon: 'Home', exact: true),
        _TabSpec(path: '/guardian/trends', label: '추이', icon: 'TrendingUp'),
        _TabSpec(path: '/guardian/risk', label: '위험신호', icon: 'AlertTriangle'),
        _TabSpec(path: '/guardian/report', label: '리포트', icon: 'FileText'),
        _TabSpec(path: '/guardian/settings', label: '설정', icon: 'Settings'),
      ],
    );
  }

  if (path.startsWith('/coord')) {
    return _ShellConfig(
      activeColor: const Color(0xFF0EA5E9),
      activeSurface: const Color(0xFFE0F2FE),
      topBanner: const _TopBannerSpec(
        height: 62,
        background: Color(0xFF1FA0D6),
        line1: '그리데이 치유마을',
        line2: '코디네이터 운영 OS',
        badge: '역할전환',
        line1Color: Colors.white,
        line2Color: Color(0xFFBAE6FD),
        badgeBackground: Color(0xFF38BDF8),
        badgeText: Color(0xFFE0F2FE),
        badgeBorderColor: Color(0xFF0F172A),
        badgeIcon: 'RefreshCw',
        roleSwitchEnabled: true,
      ),
      tabs: const <_TabSpec>[
        _TabSpec(path: '/coord', label: '캠프보드', icon: 'BarChart3', exact: true),
        _TabSpec(path: '/coord/check-report', label: '체크리포트', icon: 'FileText'),
        _TabSpec(path: '/coord/sessions', label: '세션진행', icon: 'Play'),
        _TabSpec(path: '/coord/participants', label: '참가자', icon: 'Users'),
        _TabSpec(path: '/coord/issues', label: '이슈문의', icon: 'AlertCircle'),
      ],
    );
  }

  if (path.startsWith('/admin')) {
    return _ShellConfig(
      activeColor: const Color(0xFF7C3AED),
      activeSurface: const Color(0xFFF3E8FF),
      topBanner: const _TopBannerSpec(
        height: 62,
        background: Color(0xFF7C3AED),
        line1: '그리데이 치유마을',
        line2: '관리자 콘솔',
        badge: '가명주',
        line1Color: Colors.white,
        line2Color: Color(0xFFE9D5FF),
        badgeBackground: Color(0xFF8B5CF6),
        badgeText: Color(0xFFF3E8FF),
      ),
      tabs: const <_TabSpec>[
        _TabSpec(path: '/admin', label: '대시보드', icon: 'BarChart3', exact: true),
        _TabSpec(path: '/admin/programs', label: '프로그램', icon: 'CalendarDays'),
        _TabSpec(path: '/admin/menu', label: '식단', icon: 'Utensils'),
        _TabSpec(path: '/admin/rooms', label: '숙소', icon: 'Building2'),
        _TabSpec(path: '/admin/more', label: '더보기', icon: 'MoreHorizontal'),
      ],
    );
  }

  if (path.startsWith('/elder')) {
    return _ShellConfig(
      activeColor: const Color(0xFF1B7A4B),
      activeSurface: const Color(0xFFE8F5EE),
      bottomTabHeight: 84,
      iconSize: 30,
      labelFontSize: 15,
      tabGap: 4,
      iconPadding: const EdgeInsets.all(4),
      tabs: const <_TabSpec>[
        _TabSpec(path: '/elder', label: '홈', icon: 'Home', exact: true),
        _TabSpec(path: '/elder/check', label: '체크', icon: 'ClipboardCheck'),
        _TabSpec(path: '/elder/report', label: '리포트', icon: 'BarChart3'),
        _TabSpec(path: '/elder/more', label: '더보기', icon: 'MoreHorizontal'),
      ],
    );
  }

  if (path.startsWith('/village')) {
    return _ShellConfig(
      activeColor: const Color(0xFF1B7A4B),
      activeSurface: const Color(0xFFE8F5EE),
      topBanner: const _TopBannerSpec(
        height: 62,
        background: Colors.white,
        line1: '그리데이 치유마을 · 3월 치유캠프',
        line2: '03.10~03.17',
        badge: 'D-15',
        line1Color: Color(0xFF1B7A4B),
        line2Color: Color(0xFF9CA3AF),
        badgeBackground: Color(0xFF1B7A4B),
        badgeText: Colors.white,
      ),
      tabs: const <_TabSpec>[
        _TabSpec(path: '/village', label: '홈', icon: 'Home', exact: true),
        _TabSpec(path: '/village/schedule', label: '일정', icon: 'Calendar'),
        _TabSpec(path: '/village/meal', label: '식단', icon: 'Utensils'),
        _TabSpec(path: '/village/notices', label: '공지', icon: 'Bell'),
        _TabSpec(path: '/village/inquiry', label: '문의', icon: 'MoreHorizontal'),
      ],
    );
  }

  return _ShellConfig(
    activeColor: AppColors.primary,
    activeSurface: AppColors.secondary,
    tabs: const <_TabSpec>[
      _TabSpec(path: '/', label: '홈', icon: 'Home', exact: true),
      _TabSpec(path: '/camp', label: '캠프', icon: 'CalendarDays'),
      _TabSpec(path: '/check', label: '체크', icon: 'ClipboardCheck'),
      _TabSpec(path: '/report', label: '리포트', icon: 'BarChart3'),
      _TabSpec(path: '/more', label: '더보기', icon: 'MoreHorizontal'),
    ],
  );
}

class _ShellConfig {
  const _ShellConfig({
    required this.activeColor,
    required this.activeSurface,
    required this.tabs,
    this.bottomTabHeight = AppSpacing.bottomTabHeight,
    this.iconSize = 22,
    this.labelFontSize = 10,
    this.tabGap = 2,
    this.iconPadding = const EdgeInsets.all(2),
    this.topBanner,
  });

  final Color activeColor;
  final Color activeSurface;
  final List<_TabSpec> tabs;
  final double bottomTabHeight;
  final double iconSize;
  final double labelFontSize;
  final double tabGap;
  final EdgeInsets iconPadding;
  final _TopBannerSpec? topBanner;
}

class _TabSpec {
  const _TabSpec({
    required this.path,
    required this.label,
    required this.icon,
    this.exact = false,
  });

  final String path;
  final String label;
  final String icon;
  final bool exact;
}

class _TopBannerSpec {
  const _TopBannerSpec({
    required this.height,
    required this.background,
    required this.line1,
    required this.line2,
    required this.badge,
    required this.line1Color,
    required this.line2Color,
    required this.badgeBackground,
    required this.badgeText,
    this.badgeBorderColor,
    this.badgeIcon,
    this.roleSwitchEnabled = false,
  });

  final double height;
  final Color background;
  final String line1;
  final String line2;
  final String badge;
  final Color line1Color;
  final Color line2Color;
  final Color badgeBackground;
  final Color badgeText;
  final Color? badgeBorderColor;
  final String? badgeIcon;
  final bool roleSwitchEnabled;
}

class _TopBanner extends StatelessWidget {
  const _TopBanner({required this.spec});

  final _TopBannerSpec spec;

  void _openRoleSwitchSheet(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    const List<
      ({UserMode mode, String label, String desc, String icon, String path})
    >
    roles =
        <
          ({UserMode mode, String label, String desc, String icon, String path})
        >[
          (
            mode: UserMode.participant,
            label: '참가자',
            desc: '내 건강 상태 점검 · 맞춤 루틴',
            icon: 'User',
            path: '/',
          ),
          (
            mode: UserMode.guardian,
            label: '보호자',
            desc: '가족 건강 변화 확인',
            icon: 'Heart',
            path: '/guardian',
          ),
          (
            mode: UserMode.coordinator,
            label: '코디네이터',
            desc: '현장 운영 · 참가자 관리',
            icon: 'ClipboardCheck',
            path: '/coord',
          ),
          (
            mode: UserMode.admin,
            label: '관리자',
            desc: '치유마을 전체 운영 총괄',
            icon: 'Shield',
            path: '/admin',
          ),
        ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: false,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.38),
      builder: (BuildContext sheetContext) {
        final UserMode current = AppStateScope.of(sheetContext).mode;
        return SafeArea(
          top: false,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1D5DB),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text('역할 전환', style: AppTypography.h2),
                const SizedBox(height: 2),
                Text(
                  '전환할 역할을 선택하세요',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 12),
                ...roles.map((
                  ({
                    UserMode mode,
                    String label,
                    String desc,
                    String icon,
                    String path,
                  })
                  item,
                ) {
                  final bool selected = current == item.mode;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        if (appState.elderMode) {
                          appState.setElderMode(false);
                        }
                        appState.setMode(item.mode);
                        Navigator.pop(sheetContext);
                        Navigator.pushNamed(context, item.path);
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFE8F5EE)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected
                                ? const Color(0xFF1B7A4B)
                                : const Color(0xFFE5E7EB),
                            width: selected ? 1.4 : 1,
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFFD1FAE5)
                                    : const Color(0xFFF3F4F6),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: LucideIcon(
                                  reactName: item.icon,
                                  size: 18,
                                  color: selected
                                      ? const Color(0xFF1B7A4B)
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
                                    item.label,
                                    style: AppTypography.title16.copyWith(
                                      color: selected
                                          ? const Color(0xFF166534)
                                          : const Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    item.desc,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (selected)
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
                                  '현재',
                                  style: AppTypography.body10.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 2),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.pop(sheetContext),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    child: Text(
                      '닫기',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget badge = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: spec.badgeBackground,
        borderRadius: BorderRadius.circular(999),
        border: spec.badgeBorderColor == null
            ? null
            : Border.all(color: spec.badgeBorderColor!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (spec.badgeIcon != null) ...<Widget>[
            LucideIcon(
              reactName: spec.badgeIcon!,
              size: 10,
              color: spec.badgeText,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            spec.badge,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              height: 1.1,
            ).copyWith(color: spec.badgeText),
          ),
        ],
      ),
    );

    return Container(
      width: double.infinity,
      height: spec.height,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: spec.background,
        border: const Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: <Widget>[
          const Text('🏔️', style: TextStyle(fontSize: 13)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  spec.line1,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    height: 1.15,
                  ).copyWith(color: spec.line1Color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  spec.line2,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    height: 1.15,
                  ).copyWith(color: spec.line2Color),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (spec.roleSwitchEnabled)
            InkWell(
              onTap: () => _openRoleSwitchSheet(context),
              borderRadius: BorderRadius.circular(999),
              child: badge,
            )
          else
            badge,
        ],
      ),
    );
  }
}
