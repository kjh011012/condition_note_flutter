import 'dart:async';

import 'package:flutter/material.dart';

import '../components/lucide_icon.dart';
import '../design_system/shadows.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';

class AdminMoreReplacementScreen extends StatefulWidget {
  const AdminMoreReplacementScreen({super.key});

  @override
  State<AdminMoreReplacementScreen> createState() =>
      _AdminMoreReplacementScreenState();
}

enum _AdminMoreSection {
  menu,
  notices,
  inquiries,
  comments,
  users,
  reports,
  settings,
}

class _AdminMoreReplacementScreenState
    extends State<AdminMoreReplacementScreen> {
  _AdminMoreSection _section = _AdminMoreSection.menu;

  static final List<_AdminNotice> _notices = <_AdminNotice>[
    const _AdminNotice(
      id: '1',
      title: '캠프 일정 안내 (3/10~3/20)',
      status: 'published',
      target: '전체',
      pinned: true,
      date: '3/9',
    ),
    const _AdminNotice(
      id: '2',
      title: '숲길 걷기 장소 변경',
      status: 'published',
      target: '참가자',
      pinned: false,
      date: '3/12',
    ),
    const _AdminNotice(
      id: '3',
      title: '주말 자유시간 안내',
      status: 'reserved',
      target: '전체',
      pinned: false,
      date: '3/14 예약',
    ),
    const _AdminNotice(
      id: '4',
      title: '알레르기 식단 관련 안내',
      status: 'temp',
      target: '보호자',
      pinned: false,
      date: '임시저장',
    ),
  ];

  static final List<_AdminInquiry> _inquiries = <_AdminInquiry>[
    const _AdminInquiry(
      id: '1',
      title: '딸(이OO): 어머니 수면 상태 문의',
      category: '건강',
      status: 'pending',
      priority: 'high',
      assignee: '이코디',
      time: '오전',
    ),
    const _AdminInquiry(
      id: '2',
      title: '참가자 박순자: 메뉴 변경 요청',
      category: '식단',
      status: 'processing',
      priority: 'medium',
      assignee: '김코디',
      time: '어제',
    ),
    const _AdminInquiry(
      id: '3',
      title: '보호자(박OO): 방문 일정 문의',
      category: '운영',
      status: 'closed',
      priority: 'low',
      assignee: '이코디',
      time: '3/10',
    ),
  ];

  static final List<_AdminComment> _comments = <_AdminComment>[
    const _AdminComment(
      id: '1',
      author: '김영숙',
      content: '숲길 걷기 정말 좋았어요',
      post: '캠프 일정 안내',
      time: '오전',
      flagged: false,
    ),
    const _AdminComment(
      id: '2',
      author: '익명',
      content: '식단이 너무 싱거워요',
      post: '알레르기 식단 안내',
      time: '어제',
      flagged: true,
    ),
    const _AdminComment(
      id: '3',
      author: '박순자',
      content: '감사합니다',
      post: '숲길 걷기 장소 변경',
      time: '어제',
      flagged: false,
    ),
  ];

  static final List<_AdminCoordinator> _coordinators = <_AdminCoordinator>[
    const _AdminCoordinator(
      name: '이코디',
      role: '코디네이터',
      groups: 'A조, B조',
      status: '활성',
    ),
    const _AdminCoordinator(
      name: '박코디',
      role: '코디네이터',
      groups: 'C조',
      status: '활성',
    ),
    const _AdminCoordinator(
      name: '김코디',
      role: '보조 코디',
      groups: '-',
      status: '활성',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    switch (_section) {
      case _AdminMoreSection.menu:
        return _buildMenu(context);
      case _AdminMoreSection.notices:
        return _buildNotices(context);
      case _AdminMoreSection.inquiries:
        return _buildInquiries(context);
      case _AdminMoreSection.comments:
        return _buildComments(context);
      case _AdminMoreSection.users:
        return _buildUsers(context);
      case _AdminMoreSection.reports:
        return _buildReports(context);
      case _AdminMoreSection.settings:
        return _buildSettings(context);
    }
  }

  Widget _buildMenu(BuildContext context) {
    final int pendingInquiryCount = _inquiries
        .where((_AdminInquiry i) => i.status == 'pending')
        .length;
    final int flaggedCommentCount = _comments
        .where((_AdminComment c) => c.flagged)
        .length;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '더보기',
                style: AppTypography.title16.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: const Color(0xFF111827),
                ),
              ),
              Text(
                '고라데이 치유마을 관리',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              _buildMoreMenuTile(
                iconName: 'CreditCard',
                iconColor: const Color(0xFF059669),
                label: '예약 · 결제 관리',
                count: 1,
                onTap: () => Navigator.pushNamed(context, '/admin/bookings'),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'Activity',
                iconColor: const Color(0xFFDC2626),
                label: '데이터 수집 통계',
                count: 4,
                onTap: () => Navigator.pushNamed(context, '/admin/data-stats'),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'FileText',
                iconColor: const Color(0xFF0EA5E9),
                label: '체크리포트 검토',
                count: 2,
                onTap: () =>
                    Navigator.pushNamed(context, '/admin/check-review'),
              ),
              const SizedBox(height: 10),
              const Divider(height: 1, color: Color(0xFFE5E7EB)),
              const SizedBox(height: 10),
              _buildMoreMenuTile(
                iconName: 'Bell',
                iconColor: const Color(0xFF7C3AED),
                label: '공지사항 관리',
                count: _notices.length,
                onTap: () =>
                    setState(() => _section = _AdminMoreSection.notices),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'MessageSquare',
                iconColor: const Color(0xFFF59E0B),
                label: '문의사항 관리',
                count: pendingInquiryCount,
                onTap: () =>
                    setState(() => _section = _AdminMoreSection.inquiries),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'MessageCircle',
                iconColor: const Color(0xFF0EA5E9),
                label: '댓글 관리',
                count: flaggedCommentCount,
                onTap: () =>
                    setState(() => _section = _AdminMoreSection.comments),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'Users',
                iconColor: const Color(0xFF1B7A4B),
                label: '사용자/권한',
                onTap: () => setState(() => _section = _AdminMoreSection.users),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'BarChart3',
                iconColor: const Color(0xFFDC2626),
                label: '리포트 센터',
                onTap: () =>
                    setState(() => _section = _AdminMoreSection.reports),
              ),
              const SizedBox(height: 8),
              _buildMoreMenuTile(
                iconName: 'Settings',
                iconColor: const Color(0xFF6B7280),
                label: '설정 (운영 정책)',
                onTap: () =>
                    setState(() => _section = _AdminMoreSection.settings),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () {
                  final AppState appState = AppStateScope.of(context);
                  appState.setMode(UserMode.participant);
                  Navigator.pushNamed(context, '/select-role');
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: AppShadows.card,
                  ),
                  child: Row(
                    children: <Widget>[
                      const LucideIcon(
                        reactName: 'User',
                        size: 18,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '역할 변경',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                      const LucideIcon(
                        reactName: 'ChevronRight',
                        size: 14,
                        color: Color(0xFF9CA3AF),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMoreMenuTile({
    required String iconName,
    required Color iconColor,
    required String label,
    int count = 0,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: LucideIcon(
                  reactName: iconName,
                  size: 18,
                  color: iconColor,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
            ),
            if (count > 0)
              Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: AppTypography.body10.copyWith(
                    color: const Color(0xFFDC2626),
                  ),
                ),
              ),
            const LucideIcon(
              reactName: 'ChevronRight',
              size: 14,
              color: Color(0xFF9CA3AF),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    Widget? trailing,
  }) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
      ),
      child: Row(
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _section = _AdminMoreSection.menu),
            borderRadius: BorderRadius.circular(999),
            child: const SizedBox(
              width: 36,
              height: 36,
              child: Center(
                child: LucideIcon(
                  reactName: 'ChevronLeft',
                  size: 22,
                  color: Color(0xFF374151),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: AppTypography.body14.copyWith(
                color: const Color(0xFF111827),
              ),
            ),
          ),
          if (trailing case final Widget trailingWidget) trailingWidget,
        ],
      ),
    );
  }

  Widget _buildNotices(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(
          context,
          title: '공지사항 관리',
          trailing: SizedBox(
            height: 32,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C3AED),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              icon: const LucideIcon(
                reactName: 'Plus',
                size: 12,
                color: Colors.white,
              ),
              label: Text(
                '작성',
                style: AppTypography.body11.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: _notices
                .map((_AdminNotice n) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              if (n.pinned)
                                const Padding(
                                  padding: EdgeInsets.only(top: 2, right: 4),
                                  child: Icon(
                                    Icons.push_pin,
                                    size: 12,
                                    color: Color(0xFF7C3AED),
                                  ),
                                ),
                              Expanded(
                                child: Text(
                                  n.title,
                                  style: AppTypography.body13.copyWith(
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                              ),
                              _adminPill(
                                status: n.status,
                                size: _AdminPillSize.small,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3E8FF),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  n.target,
                                  style: AppTypography.body10.copyWith(
                                    color: const Color(0xFF7C3AED),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                n.date,
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: <Widget>[
                              _adminTinyAction(
                                label: '수정',
                                icon: Icons.edit_outlined,
                              ),
                              _adminTinyAction(
                                label: n.pinned ? '고정 해제' : '고정',
                                icon: Icons.push_pin_outlined,
                              ),
                              _adminTinyAction(
                                label: '삭제',
                                icon: Icons.delete_outline,
                                danger: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
      ],
    );
  }

  Widget _buildInquiries(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(context, title: '문의사항 관리'),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: _inquiries
                .map((_AdminInquiry inquiry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  inquiry.title,
                                  style: AppTypography.body13.copyWith(
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                              ),
                              _priorityPill(inquiry.priority),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: <Widget>[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  inquiry.category,
                                  style: AppTypography.body10.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              _adminPill(
                                status: inquiry.status,
                                size: _AdminPillSize.small,
                              ),
                              const Spacer(),
                              Text(
                                '담당 ${inquiry.assignee} · ${inquiry.time}',
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
      ],
    );
  }

  Widget _buildComments(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(context, title: '댓글 관리'),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: _comments
                .map((_AdminComment comment) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: AppShadows.card,
                        border: comment.flagged
                            ? Border.all(
                                color: const Color(
                                  0xFFDC2626,
                                ).withValues(alpha: 0.3),
                              )
                            : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Text(
                                comment.author,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF111827),
                                ),
                              ),
                              if (comment.flagged)
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF2F2),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '신고됨',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFFDC2626),
                                    ),
                                  ),
                                ),
                              const Spacer(),
                              Text(
                                comment.time,
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            comment.content,
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF374151),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '게시글: ${comment.post}',
                            style: AppTypography.body10.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: <Widget>[
                              _adminTinyAction(
                                label: '숨김',
                                icon: Icons.visibility_off_outlined,
                              ),
                              _adminTinyAction(
                                label: '삭제',
                                icon: Icons.delete_outline,
                                danger: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
      ],
    );
  }

  Widget _buildUsers(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(context, title: '사용자/권한'),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '코디네이터 계정',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ..._coordinators.map((_AdminCoordinator c) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFFF3F4F6)),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: Color(0xFFE0F2FE),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  c.name.substring(0, 1),
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF0EA5E9),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    c.name,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    '${c.role} · ${c.groups}',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _adminPill(
                              status: 'normal',
                              size: _AdminPillSize.small,
                              label: c.status,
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
                padding: const EdgeInsets.all(16),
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
                        const LucideIcon(
                          reactName: 'Shield',
                          size: 14,
                          color: Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '데이터 보안 정책',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '참가자 데이터는 동의 범위 내에서만 열람 가능합니다. 보호자 연결은 참가자 승인 후 활성화됩니다.',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF6B7280),
                        height: 1.6,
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

  Widget _buildReports(BuildContext context) {
    final List<String> dates = <String>['3/12(수)', '3/11(화)', '3/10(월)'];
    final List<Map<String, String>> summary = <Map<String, String>>[
      <String, String>{'label': '프로그램 참여율', 'value': '82%'},
      <String, String>{'label': '이슈 처리율', 'value': '75%'},
      <String, String>{'label': '측정 완료율', 'value': '91%'},
      <String, String>{'label': '체크리포트 제출율', 'value': '89%'},
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(context, title: '리포트 센터'),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '코디네이터 체크리포트',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...dates.map((String date) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFFF3F4F6)),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                date,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF374151),
                                ),
                              ),
                            ),
                            _adminPill(
                              status: 'completed',
                              size: _AdminPillSize.small,
                            ),
                            const SizedBox(width: 6),
                            _adminPill(
                              status: 'completed',
                              size: _AdminPillSize.small,
                            ),
                            const SizedBox(width: 6),
                            _adminPill(
                              status: 'submitted',
                              size: _AdminPillSize.small,
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C3AED),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const LucideIcon(
                    reactName: 'Download',
                    size: 16,
                    color: Colors.white,
                  ),
                  label: Text(
                    '주간 리포트 PDF 생성',
                    style: AppTypography.body14.copyWith(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '운영 성과 요약',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...summary.map((Map<String, String> item) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFFF3F4F6)),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                item['label']!,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                            Text(
                              item['value']!,
                              style: AppTypography.body13.copyWith(
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettings(BuildContext context) {
    final List<({String iconName, String label, String desc})>
    settings = <({String iconName, String label, String desc})>[
      (iconName: 'Bell', label: '공지 템플릿 관리', desc: '자주 사용하는 공지 문구를 저장합니다'),
      (iconName: 'MessageSquare', label: '문의 카테고리 관리', desc: '건강/식단/운영/숙소/기타'),
      (
        iconName: 'Settings2',
        label: '자동 알림 규칙',
        desc: '측정 누락 2일, 프로그램 불참 2회 시 알림',
      ),
      (iconName: 'Shield', label: '데이터 보관 정책', desc: '캠프 종료 후 90일 보관 (안내용)'),
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _buildSectionHeader(context, title: '설정 (운영 정책)'),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: settings
                .map((({String iconName, String label, String desc}) item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: AppShadows.card,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          LucideIcon(
                            reactName: item.iconName,
                            size: 16,
                            color: const Color(0xFF6B7280),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.label,
                                  style: AppTypography.body13.copyWith(
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                                Text(
                                  item.desc,
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
      ],
    );
  }
}

class AdminMenuReplacementScreen extends StatefulWidget {
  const AdminMenuReplacementScreen({super.key});

  @override
  State<AdminMenuReplacementScreen> createState() =>
      _AdminMenuReplacementScreenState();
}

class _AdminMenuReplacementScreenState
    extends State<AdminMenuReplacementScreen> {
  late int _viewYear;
  late int _viewMonth;
  final DateTime _today = DateTime.now();

  static const List<String> _dayHeaders = <String>[
    '일',
    '월',
    '화',
    '수',
    '목',
    '금',
    '토',
  ];
  static const Map<String, Color> _mealDots = <String, Color>{
    '아침': Color(0xFFF59E0B),
    '점심': Color(0xFF0EA5E9),
    '저녁': Color(0xFF7C3AED),
  };

  @override
  void initState() {
    super.initState();
    _viewYear = _today.year;
    _viewMonth = _today.month;
  }

  String _dateStr(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  List<_AdminCalendarCell> _buildCalendarDays() {
    final int firstDay = DateTime(_viewYear, _viewMonth, 1).weekday % 7;
    final int daysInMonth = DateTime(_viewYear, _viewMonth + 1, 0).day;
    final int prevMonthDays = DateTime(_viewYear, _viewMonth, 0).day;
    final List<_AdminCalendarCell> cells = <_AdminCalendarCell>[];

    for (int i = firstDay - 1; i >= 0; i -= 1) {
      final int day = prevMonthDays - i;
      final int month = _viewMonth == 1 ? 12 : _viewMonth - 1;
      final int year = _viewMonth == 1 ? _viewYear - 1 : _viewYear;
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    for (int day = 1; day <= daysInMonth; day += 1) {
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: true,
          dateStr:
              '$_viewYear-${_viewMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    final int remaining = 42 - cells.length;
    for (int day = 1; day <= remaining; day += 1) {
      final int month = _viewMonth == 12 ? 1 : _viewMonth + 1;
      final int year = _viewMonth == 12 ? _viewYear + 1 : _viewYear;
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    return cells;
  }

  Map<int, List<String>> _buildMenuStatus() {
    final int daysInMonth = DateTime(_viewYear, _viewMonth + 1, 0).day;
    final Map<int, List<String>> result = <int, List<String>>{};
    for (int day = 1; day <= daysInMonth; day += 1) {
      final int dayOfWeek = DateTime(_viewYear, _viewMonth, day).weekday % 7;
      if (dayOfWeek == 0) {
        continue;
      }
      if (dayOfWeek == 6) {
        result[day] = <String>['아침', '점심'];
      } else {
        result[day] = <String>['아침', '점심', '저녁'];
      }
    }
    return result;
  }

  List<DateTime> _thisWeekDates() {
    final int dow = _today.weekday % 7;
    final DateTime start = _today.subtract(Duration(days: dow - 1));
    return List<DateTime>.generate(7, (int i) => start.add(Duration(days: i)));
  }

  int _weekNumber(DateTime date) {
    final DateTime first = DateTime(date.year, date.month, 1);
    return ((date.day + (first.weekday % 7)) / 7).ceil();
  }

  void _prevMonth() {
    setState(() {
      if (_viewMonth == 1) {
        _viewYear -= 1;
        _viewMonth = 12;
      } else {
        _viewMonth -= 1;
      }
    });
  }

  void _nextMonth() {
    setState(() {
      if (_viewMonth == 12) {
        _viewYear += 1;
        _viewMonth = 1;
      } else {
        _viewMonth += 1;
      }
    });
  }

  void _goToday() {
    setState(() {
      _viewYear = _today.year;
      _viewMonth = _today.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_AdminCalendarCell> calendarDays = _buildCalendarDays();
    final Map<int, List<String>> menuStatus = _buildMenuStatus();
    final List<DateTime> thisWeekDates = _thisWeekDates();
    final String todayStr = _dateStr(_today);
    final int daysInMonth = DateTime(_viewYear, _viewMonth + 1, 0).day;
    final int totalRegistered = menuStatus.values.fold<int>(
      0,
      (int sum, List<String> meals) => sum + meals.length,
    );

    void openDate(String dateStr) {
      Navigator.pushNamed(context, '/admin/menu/detail?date=$dateStr');
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    '식단 관리',
                    style: AppTypography.title16.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  SizedBox(
                    height: 32,
                    child: TextButton(
                      onPressed: _goToday,
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(
                          0xFF7C3AED,
                        ).withValues(alpha: 0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: Text(
                        '오늘',
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFF7C3AED),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '날짜를 선택하여 메뉴를 등록·관리하세요',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: AppShadows.card,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                InkWell(
                  onTap: _prevMonth,
                  borderRadius: BorderRadius.circular(999),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ChevronLeft',
                        size: 20,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
                Column(
                  children: <Widget>[
                    Text(
                      '$_viewYear년 $_viewMonth월',
                      style: AppTypography.title16.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    Text(
                      '$totalRegistered끼 등록 / $daysInMonth일',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: _nextMonth,
                  borderRadius: BorderRadius.circular(999),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ChevronRight',
                        size: 20,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            children: <Widget>[
              ..._mealDots.entries.map((MapEntry<String, Color> entry) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: entry.value,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        entry.key,
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Spacer(),
              Row(
                children: <Widget>[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE5E7EB),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '미등록',
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.card,
            ),
            child: Column(
              children: <Widget>[
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF3F4F6)),
                    ),
                  ),
                  child: Row(
                    children: List<Widget>.generate(_dayHeaders.length, (
                      int i,
                    ) {
                      final Color c = i == 0
                          ? const Color(0xFFDC2626)
                          : i == 6
                          ? const Color(0xFF2563EB)
                          : const Color(0xFF6B7280);
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            _dayHeaders[i],
                            textAlign: TextAlign.center,
                            style: AppTypography.body11.copyWith(color: c),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: calendarDays.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final _AdminCalendarCell cell = calendarDays[index];
                    final bool isToday = cell.dateStr == todayStr;
                    final List<String> meals = cell.inMonth
                        ? (menuStatus[cell.date] ?? <String>[])
                        : <String>[];
                    final bool isEmpty = meals.isEmpty;
                    final int dayOfWeek = index % 7;
                    final Color dayColor = isToday
                        ? Colors.white
                        : dayOfWeek == 0
                        ? const Color(0xFFDC2626)
                        : dayOfWeek == 6
                        ? const Color(0xFF2563EB)
                        : const Color(0xFF374151);

                    return Opacity(
                      opacity: cell.inMonth ? 1 : 0.3,
                      child: InkWell(
                        onTap: () => openDate(cell.dateStr),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isToday
                                ? const Color(
                                    0xFF7C3AED,
                                  ).withValues(alpha: 0.04)
                                : Colors.white,
                            border: const Border(
                              right: BorderSide(color: Color(0xFFF9FAFB)),
                              bottom: BorderSide(color: Color(0xFFF9FAFB)),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: isToday
                                      ? const Color(0xFF7C3AED)
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${cell.date}',
                                    style: AppTypography.body12.copyWith(
                                      color: dayColor,
                                    ),
                                  ),
                                ),
                              ),
                              if (cell.inMonth) ...<Widget>[
                                const SizedBox(height: 4),
                                if (isEmpty)
                                  Container(
                                    width: 5,
                                    height: 5,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE5E7EB),
                                      shape: BoxShape.circle,
                                    ),
                                  )
                                else
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: meals
                                        .map((String meal) {
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1.5,
                                            ),
                                            width: 5,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              color:
                                                  _mealDots[meal] ??
                                                  const Color(0xFF9CA3AF),
                                              shape: BoxShape.circle,
                                            ),
                                          );
                                        })
                                        .toList(growable: false),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '이번 주 식단 현황',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
              Text(
                '${_today.month}월 ${_weekNumber(_today)}주차',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 98,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            children: thisWeekDates
                .map((DateTime date) {
                  final String dateStr = _dateStr(date);
                  final String dayName = _dayHeaders[date.weekday % 7];
                  final bool isToday = dateStr == todayStr;
                  final List<String> dayMenus =
                      date.month == _viewMonth &&
                          menuStatus.containsKey(date.day)
                      ? (menuStatus[date.day] ?? <String>[])
                      : <String>[];

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () => openDate(dateStr),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 72,
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 8),
                        decoration: BoxDecoration(
                          color: isToday
                              ? const Color(0xFF7C3AED)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: AppShadows.card,
                        ),
                        child: Column(
                          children: <Widget>[
                            Text(
                              dayName,
                              style: AppTypography.body10.copyWith(
                                color: isToday
                                    ? Colors.white.withValues(alpha: 0.7)
                                    : const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${date.day}',
                              style: AppTypography.title16.copyWith(
                                color: isToday
                                    ? Colors.white
                                    : const Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 4),
                            if (dayMenus.isNotEmpty)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: dayMenus
                                    .map((String meal) {
                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 1,
                                        ),
                                        width: 4,
                                        height: 4,
                                        decoration: BoxDecoration(
                                          color: isToday
                                              ? Colors.white.withValues(
                                                  alpha: 0.7,
                                                )
                                              : _mealDots[meal] ??
                                                    const Color(0xFF9CA3AF),
                                          shape: BoxShape.circle,
                                        ),
                                      );
                                    })
                                    .toList(growable: false),
                              )
                            else
                              Text(
                                '—',
                                style: AppTypography.body10.copyWith(
                                  color: isToday
                                      ? Colors.white.withValues(alpha: 0.6)
                                      : const Color(0xFFD1D5DB),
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
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => openDate(todayStr),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C3AED),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 0,
              ),
              icon: const Icon(
                Icons.restaurant_menu,
                size: 18,
                color: Colors.white,
              ),
              label: Text(
                '오늘 식단 관리하기',
                style: AppTypography.body14.copyWith(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AdminMenuDetailReplacementScreen extends StatefulWidget {
  const AdminMenuDetailReplacementScreen({super.key, this.initialDate});

  final String? initialDate;

  @override
  State<AdminMenuDetailReplacementScreen> createState() =>
      _AdminMenuDetailReplacementScreenState();
}

class _AdminMenuDetailReplacementScreenState
    extends State<AdminMenuDetailReplacementScreen> {
  static const List<String> _mealOrder = <String>['아침', '점심', '저녁', '간식'];
  static const Map<String, Color> _mealColors = <String, Color>{
    '아침': Color(0xFFF59E0B),
    '점심': Color(0xFF0EA5E9),
    '저녁': Color(0xFF7C3AED),
    '간식': Color(0xFFEC4899),
  };
  static const List<String> _allergenOptions = <String>[
    '대두',
    '계란',
    '밀',
    '유제품',
    '생선',
    '갑각류',
    '견과류',
    '땅콩',
  ];
  static const List<String> _nutritionOptions = <String>[
    '단백질',
    '섬유질',
    '저염',
    '저당',
    '오메가3',
    '철분',
    '칼슘',
    '식이섬유',
    '소화촉진',
    '채소',
    '탄수화물',
  ];

  late final String _dateStr;
  late List<_AdminMenuItemRecord> _items;
  String? _editingId;
  bool _adding = false;
  _AdminMenuFormData _form = const _AdminMenuFormData();
  String? _deleteConfirmId;
  bool _copiedToast = false;
  Timer? _toastTimer;

  bool get _isFormOpen => _adding || _editingId != null;

  @override
  void initState() {
    super.initState();
    final DateTime now = DateTime.now();
    _dateStr = _normalizeDate(widget.initialDate, now);
    _items = _seedMenuForDate(_dateStr);
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    super.dispose();
  }

  String _normalizeDate(String? raw, DateTime fallback) {
    if (raw != null && raw.length == 10) {
      final DateTime? parsed = DateTime.tryParse(raw);
      if (parsed != null) {
        return '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
      }
    }
    return '${fallback.year}-${fallback.month.toString().padLeft(2, '0')}-${fallback.day.toString().padLeft(2, '0')}';
  }

  List<_AdminMenuItemRecord> _seedMenuForDate(String dateStr) {
    final DateTime date = DateTime.parse(dateStr);
    final int dow = date.weekday % 7;
    if (dow == 0) {
      return <_AdminMenuItemRecord>[];
    }

    List<_AdminMenuItemRecord> base(int w) {
      switch (w) {
        case 1:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '현미밥 · 된장국 · 나물 3종',
              allergens: const <String>['대두'],
              nutrition: const <String>['단백질', '섬유질'],
              memo: '알레르기 해당자 → 두부 대체',
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '닭가슴살 샐러드 · 잡곡밥',
              allergens: const <String>[],
              nutrition: const <String>['단백질', '저염'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-3',
              meal: '저녁',
              name: '생선구이 · 미역국 · 계절 과일',
              allergens: const <String>['생선'],
              nutrition: const <String>['오메가3', '단백질'],
            ),
          ];
        case 2:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '오트밀 · 과일 요거트',
              allergens: const <String>['유제품'],
              nutrition: const <String>['식이섬유'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '비빔밥 · 두부탕',
              allergens: const <String>['대두', '계란'],
              nutrition: const <String>['단백질', '채소'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-3',
              meal: '저녁',
              name: '두부스테이크 · 잡곡밥 · 무국',
              allergens: const <String>['대두'],
              nutrition: const <String>['단백질'],
            ),
          ];
        case 3:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '잡곡밥 · 시래기국 · 계란말이',
              allergens: const <String>['계란'],
              nutrition: const <String>['단백질'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '닭가슴살 카레 · 현미밥',
              allergens: const <String>[],
              nutrition: const <String>['단백질', '저당'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-3',
              meal: '저녁',
              name: '연어구이 · 채소볶음 · 과일',
              allergens: const <String>['생선'],
              nutrition: const <String>['오메가3'],
            ),
          ];
        case 4:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '토스트 · 스크램블 에그 · 샐러드',
              allergens: const <String>['계란', '밀'],
              nutrition: const <String>['단백질'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '불고기덮밥 · 콩나물국',
              allergens: const <String>['대두'],
              nutrition: const <String>['단백질', '철분'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-3',
              meal: '저녁',
              name: '닭볶음탕 · 현미밥 · 김치',
              allergens: const <String>[],
              nutrition: const <String>['단백질'],
            ),
          ];
        case 5:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '죽 · 반찬 2종',
              allergens: const <String>[],
              nutrition: const <String>['소화촉진'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '잔치국수 · 유부초밥',
              allergens: const <String>['밀', '대두'],
              nutrition: const <String>['탄수화물'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-3',
              meal: '저녁',
              name: '삼겹살구이 · 쌈채소 · 된장찌개',
              allergens: const <String>['대두'],
              nutrition: const <String>['단백질'],
            ),
          ];
        case 6:
          return <_AdminMenuItemRecord>[
            _AdminMenuItemRecord(
              id: '$dateStr-1',
              meal: '아침',
              name: '샌드위치 · 우유 · 과일',
              allergens: const <String>['밀', '유제품'],
              nutrition: const <String>['단백질', '칼슘'],
            ),
            _AdminMenuItemRecord(
              id: '$dateStr-2',
              meal: '점심',
              name: '해물파전 · 잡곡밥',
              allergens: const <String>['갑각류'],
              nutrition: const <String>['단백질'],
            ),
          ];
        default:
          return <_AdminMenuItemRecord>[];
      }
    }

    return base(dow);
  }

  String _formatKorDate(String dateStr) {
    final DateTime d = DateTime.parse(dateStr);
    const List<String> dayNames = <String>['일', '월', '화', '수', '목', '금', '토'];
    return '${d.year}년 ${d.month}월 ${d.day}일 (${dayNames[d.weekday % 7]})';
  }

  void _startAdd([String meal = '아침']) {
    setState(() {
      _form = _AdminMenuFormData(meal: meal);
      _adding = true;
      _editingId = null;
      _deleteConfirmId = null;
    });
  }

  void _startEdit(_AdminMenuItemRecord item) {
    setState(() {
      _form = _AdminMenuFormData(
        meal: item.meal,
        name: item.name,
        allergens: List<String>.from(item.allergens),
        nutrition: List<String>.from(item.nutrition),
        memo: item.memo ?? '',
      );
      _editingId = item.id;
      _adding = false;
      _deleteConfirmId = null;
    });
  }

  void _saveItem() {
    if (_form.name.trim().isEmpty) {
      return;
    }

    setState(() {
      if (_editingId != null) {
        _items = _items
            .map((_AdminMenuItemRecord item) {
              if (item.id != _editingId) {
                return item;
              }
              return item.copyWith(
                meal: _form.meal,
                name: _form.name.trim(),
                allergens: _form.allergens,
                nutrition: _form.nutrition,
                memo: _form.memo.trim().isEmpty ? null : _form.memo.trim(),
              );
            })
            .toList(growable: false);
        _editingId = null;
      } else {
        _items = <_AdminMenuItemRecord>[
          ..._items,
          _AdminMenuItemRecord(
            id: '$_dateStr-${DateTime.now().millisecondsSinceEpoch}',
            meal: _form.meal,
            name: _form.name.trim(),
            allergens: _form.allergens,
            nutrition: _form.nutrition,
            memo: _form.memo.trim().isEmpty ? null : _form.memo.trim(),
          ),
        ];
        _adding = false;
      }

      _form = const _AdminMenuFormData();
    });
  }

  void _cancelForm() {
    setState(() {
      _editingId = null;
      _adding = false;
      _form = const _AdminMenuFormData();
      _deleteConfirmId = null;
    });
  }

  void _deleteItem(String id) {
    setState(() {
      _items = _items
          .where((_AdminMenuItemRecord item) => item.id != id)
          .toList(growable: false);
      _deleteConfirmId = null;
      if (_editingId == id) {
        _editingId = null;
      }
    });
  }

  void _copyMenu() {
    _toastTimer?.cancel();
    setState(() {
      _copiedToast = true;
    });
    _toastTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _copiedToast = false;
      });
    });
  }

  Map<String, List<_AdminMenuItemRecord>> _groupedItems() {
    final Map<String, List<_AdminMenuItemRecord>> grouped =
        <String, List<_AdminMenuItemRecord>>{
          for (final String meal in _mealOrder) meal: <_AdminMenuItemRecord>[],
        };
    for (final _AdminMenuItemRecord item in _items) {
      grouped.putIfAbsent(item.meal, () => <_AdminMenuItemRecord>[]).add(item);
    }
    return grouped;
  }

  void _toggleAllergen(String tag) {
    final List<String> list = List<String>.from(_form.allergens);
    if (list.contains(tag)) {
      list.remove(tag);
    } else {
      list.add(tag);
    }
    setState(() {
      _form = _form.copyWith(allergens: list);
    });
  }

  void _toggleNutrition(String tag) {
    final List<String> list = List<String>.from(_form.nutrition);
    if (list.contains(tag)) {
      list.remove(tag);
    } else {
      list.add(tag);
    }
    setState(() {
      _form = _form.copyWith(nutrition: list);
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<_AdminMenuItemRecord>> grouped = _groupedItems();

    return Stack(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 56, bottom: 84),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: _mealOrder
                .map((String meal) {
                  final List<_AdminMenuItemRecord> mealItems =
                      grouped[meal] ?? <_AdminMenuItemRecord>[];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: _mealColors[meal],
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              meal,
                              style: AppTypography.body14.copyWith(
                                color: const Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${mealItems.length}건',
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            const Spacer(),
                            SizedBox(
                              height: 28,
                              child: OutlinedButton.icon(
                                onPressed: () => _startAdd(meal),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: const Color(
                                      0xFF7C3AED,
                                    ).withValues(alpha: 0.3),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                ),
                                icon: const LucideIcon(
                                  reactName: 'Plus',
                                  size: 12,
                                  color: Color(0xFF7C3AED),
                                ),
                                label: Text(
                                  '추가',
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF7C3AED),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (mealItems.isEmpty && !_isFormOpen)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Column(
                              children: <Widget>[
                                const Icon(
                                  Icons.restaurant_menu,
                                  size: 24,
                                  color: Color(0xFFD1D5DB),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '등록된 메뉴 없음',
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                InkWell(
                                  onTap: () => _startAdd(meal),
                                  child: Text(
                                    '메뉴 등록하기',
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF7C3AED),
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ...mealItems.map((_AdminMenuItemRecord item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _editingId == item.id
                                ? _buildMenuFormCard()
                                : Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      boxShadow: AppShadows.card,
                                    ),
                                    child: Column(
                                      children: <Widget>[
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                color:
                                                    (_mealColors[item.meal] ??
                                                            const Color(
                                                              0xFF9CA3AF,
                                                            ))
                                                        .withValues(
                                                          alpha: 0.16,
                                                        ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  item.meal,
                                                  style: AppTypography.body11
                                                      .copyWith(
                                                        color:
                                                            _mealColors[item
                                                                .meal] ??
                                                            const Color(
                                                              0xFF9CA3AF,
                                                            ),
                                                      ),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Text(
                                                    item.name,
                                                    style: AppTypography.body13
                                                        .copyWith(
                                                          color: const Color(
                                                            0xFF111827,
                                                          ),
                                                        ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Wrap(
                                                    spacing: 6,
                                                    runSpacing: 6,
                                                    children: <Widget>[
                                                      ...item.allergens.map((
                                                        String a,
                                                      ) {
                                                        return Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 6,
                                                                vertical: 2,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: const Color(
                                                              0xFFFEF2F2,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  999,
                                                                ),
                                                          ),
                                                          child: Text(
                                                            '⚠ $a',
                                                            style: AppTypography
                                                                .body10
                                                                .copyWith(
                                                                  color: const Color(
                                                                    0xFFDC2626,
                                                                  ),
                                                                ),
                                                          ),
                                                        );
                                                      }),
                                                      ...item.nutrition.map((
                                                        String n,
                                                      ) {
                                                        return Container(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 6,
                                                                vertical: 2,
                                                              ),
                                                          decoration: BoxDecoration(
                                                            color: const Color(
                                                              0xFFE8F5EE,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  999,
                                                                ),
                                                          ),
                                                          child: Text(
                                                            n,
                                                            style: AppTypography
                                                                .body10
                                                                .copyWith(
                                                                  color: const Color(
                                                                    0xFF1B7A4B,
                                                                  ),
                                                                ),
                                                          ),
                                                        );
                                                      }),
                                                    ],
                                                  ),
                                                  if (item.memo != null &&
                                                      item.memo!.isNotEmpty)
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            top: 6,
                                                          ),
                                                      child: Text(
                                                        '💬 ${item.memo!}',
                                                        style: AppTypography
                                                            .body10
                                                            .copyWith(
                                                              color:
                                                                  const Color(
                                                                    0xFF9CA3AF,
                                                                  ),
                                                            ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ),
                                            Column(
                                              children: <Widget>[
                                                InkWell(
                                                  onTap: () => _startEdit(item),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                  child: Container(
                                                    width: 32,
                                                    height: 32,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFF3F4F6,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            999,
                                                          ),
                                                    ),
                                                    child: const Center(
                                                      child: Icon(
                                                        Icons.edit_outlined,
                                                        size: 14,
                                                        color: Color(
                                                          0xFF6B7280,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 6),
                                                InkWell(
                                                  onTap: () => setState(
                                                    () => _deleteConfirmId =
                                                        item.id,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                  child: Container(
                                                    width: 32,
                                                    height: 32,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFFEF2F2,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            999,
                                                          ),
                                                    ),
                                                    child: const Center(
                                                      child: Icon(
                                                        Icons.delete_outline,
                                                        size: 14,
                                                        color: Color(
                                                          0xFFDC2626,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        if (_deleteConfirmId == item.id)
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 12,
                                            ),
                                            padding: const EdgeInsets.only(
                                              top: 12,
                                            ),
                                            decoration: const BoxDecoration(
                                              border: Border(
                                                top: BorderSide(
                                                  color: Color(0xFFF3F4F6),
                                                ),
                                              ),
                                            ),
                                            child: Row(
                                              children: <Widget>[
                                                Expanded(
                                                  child: Text(
                                                    '이 메뉴를 삭제할까요?',
                                                    style: AppTypography.body11
                                                        .copyWith(
                                                          color: const Color(
                                                            0xFFDC2626,
                                                          ),
                                                        ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                SizedBox(
                                                  height: 28,
                                                  child: OutlinedButton(
                                                    onPressed: () => setState(
                                                      () => _deleteConfirmId =
                                                          null,
                                                    ),
                                                    style: OutlinedButton.styleFrom(
                                                      side: const BorderSide(
                                                        color: Color(
                                                          0xFFE5E7EB,
                                                        ),
                                                      ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                      ),
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                          ),
                                                    ),
                                                    child: Text(
                                                      '취소',
                                                      style: AppTypography
                                                          .body11
                                                          .copyWith(
                                                            color: const Color(
                                                              0xFF374151,
                                                            ),
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                SizedBox(
                                                  height: 28,
                                                  child: ElevatedButton(
                                                    onPressed: () =>
                                                        _deleteItem(item.id),
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor:
                                                          const Color(
                                                            0xFFDC2626,
                                                          ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                      ),
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                          ),
                                                      elevation: 0,
                                                    ),
                                                    child: Text(
                                                      '삭제',
                                                      style: AppTypography
                                                          .body11
                                                          .copyWith(
                                                            color: Colors.white,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                          );
                        }),
                        if (_adding && _form.meal == meal) _buildMenuFormCard(),
                      ],
                    ),
                  );
                })
                .toList(growable: false),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () => Navigator.pushNamed(context, '/admin/menu'),
                  borderRadius: BorderRadius.circular(999),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ChevronLeft',
                        size: 22,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _formatKorDate(_dateStr),
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        '식단 ${_items.length}건 등록',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 32,
                  child: OutlinedButton.icon(
                    onPressed: _copyMenu,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
                    icon: const LucideIcon(
                      reactName: 'Copy',
                      size: 12,
                      color: Color(0xFF374151),
                    ),
                    label: Text(
                      '복사',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_copiedToast)
          Positioned(
            top: 64,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppShadows.emphasis,
                ),
                child: Text(
                  '메뉴가 클립보드에 복사되었습니다',
                  style: AppTypography.body12.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: () => _startAdd(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      icon: const LucideIcon(
                        reactName: 'Plus',
                        size: 18,
                        color: Colors.white,
                      ),
                      label: Text(
                        '메뉴 등록',
                        style: AppTypography.body14.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    icon: const LucideIcon(
                      reactName: 'Bell',
                      size: 16,
                      color: Color(0xFF374151),
                    ),
                    label: Text(
                      '공지',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuFormCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: AppShadows.emphasis,
        border: Border.all(
          color: const Color(0xFF7C3AED).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: _mealOrder
                .map((String meal) {
                  final bool selected = _form.meal == meal;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: InkWell(
                        onTap: () =>
                            setState(() => _form = _form.copyWith(meal: meal)),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                            color: selected
                                ? (_mealColors[meal] ?? const Color(0xFF7C3AED))
                                : const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              meal,
                              style: AppTypography.body11.copyWith(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF6B7280),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: TextEditingController(text: _form.name)
              ..selection = TextSelection.collapsed(offset: _form.name.length),
            onChanged: (String v) =>
                setState(() => _form = _form.copyWith(name: v)),
            decoration: InputDecoration(
              hintText: '메뉴명 (예: 현미밥 · 된장국 · 나물 3종)',
              hintStyle: AppTypography.body13.copyWith(
                color: const Color(0xFFD1D5DB),
              ),
              filled: true,
              fillColor: const Color(0xFFF7F8FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              const Icon(
                Icons.warning_amber_rounded,
                size: 12,
                color: Color(0xFFDC2626),
              ),
              const SizedBox(width: 4),
              Text(
                '알레르기 정보',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _allergenOptions
                .map((String a) {
                  final bool selected = _form.allergens.contains(a);
                  return InkWell(
                    onTap: () => _toggleAllergen(a),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFDC2626)
                            : const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        a,
                        style: AppTypography.body10.copyWith(
                          color: selected
                              ? Colors.white
                              : const Color(0xFFDC2626),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: 10),
          Text(
            '영양 태그',
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _nutritionOptions
                .map((String n) {
                  final bool selected = _form.nutrition.contains(n);
                  return InkWell(
                    onTap: () => _toggleNutrition(n),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF1B7A4B)
                            : const Color(0xFFE8F5EE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        n,
                        style: AppTypography.body10.copyWith(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF1B7A4B),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: TextEditingController(text: _form.memo)
              ..selection = TextSelection.collapsed(offset: _form.memo.length),
            onChanged: (String v) =>
                setState(() => _form = _form.copyWith(memo: v)),
            minLines: 2,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: '운영 메모 (선택)',
              hintStyle: AppTypography.body12.copyWith(
                color: const Color(0xFFD1D5DB),
              ),
              filled: true,
              fillColor: const Color(0xFFF7F8FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: _form.name.trim().isEmpty ? null : _saveItem,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7C3AED),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    icon: const LucideIcon(
                      reactName: 'Check',
                      size: 14,
                      color: Colors.white,
                    ),
                    label: Text(
                      '저장',
                      style: AppTypography.body13.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                height: 40,
                child: OutlinedButton.icon(
                  onPressed: _cancelForm,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: const LucideIcon(
                    reactName: 'X',
                    size: 14,
                    color: Color(0xFF6B7280),
                  ),
                  label: Text(
                    '취소',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AdminProgramsReplacementScreen extends StatefulWidget {
  const AdminProgramsReplacementScreen({super.key});

  @override
  State<AdminProgramsReplacementScreen> createState() =>
      _AdminProgramsReplacementScreenState();
}

class _AdminProgramsReplacementScreenState
    extends State<AdminProgramsReplacementScreen> {
  String _viewMode = 'calendar';
  late int _viewYear;
  late int _viewMonth;
  String _search = '';
  String _purposeFilter = '전체';
  final DateTime _today = DateTime.now();

  static const List<String> _dayHeaders = <String>[
    '일',
    '월',
    '화',
    '수',
    '목',
    '금',
    '토',
  ];
  static const List<String> _purposeTags = <String>[
    '전체',
    '수면',
    '리듬',
    '스트레스',
    '인지',
    '사회활동',
  ];
  static const Map<String, Color> _purposeColors = <String, Color>{
    '스트레스': Color(0xFF7C3AED),
    '리듬': Color(0xFF0EA5E9),
    '수면': Color(0xFF6366F1),
    '사회활동': Color(0xFFF59E0B),
    '인지': Color(0xFFEC4899),
  };

  final List<_AdminProgram> _programs = <_AdminProgram>[
    const _AdminProgram(
      id: '1',
      name: '아침 명상',
      purpose: '스트레스',
      difficulty: '쉬움',
      duration: '30분',
      place: '명상실',
      prep: '매트, 향초',
      capacity: 20,
      coordinator: '이코디',
      active: true,
    ),
    const _AdminProgram(
      id: '2',
      name: '숲길 걷기',
      purpose: '리듬',
      difficulty: '쉬움',
      duration: '60분',
      place: '치유숲',
      prep: '편한 신발',
      capacity: 25,
      coordinator: '이코디',
      active: true,
    ),
    const _AdminProgram(
      id: '3',
      name: '치유 요가',
      purpose: '수면',
      difficulty: '보통',
      duration: '50분',
      place: '다목적실',
      prep: '요가매트',
      capacity: 15,
      coordinator: '박코디',
      active: true,
    ),
    const _AdminProgram(
      id: '4',
      name: '자연식 요리',
      purpose: '사회활동',
      difficulty: '보통',
      duration: '90분',
      place: '쿠킹홀',
      prep: '앞치마',
      capacity: 12,
      coordinator: '김코디',
      active: true,
    ),
    const _AdminProgram(
      id: '5',
      name: '숲속 대화',
      purpose: '사회활동',
      difficulty: '쉬움',
      duration: '60분',
      place: '쉼터',
      prep: '-',
      capacity: 20,
      coordinator: '이코디',
      active: true,
    ),
    const _AdminProgram(
      id: '6',
      name: '두뇌 활동',
      purpose: '인지',
      difficulty: '보통',
      duration: '40분',
      place: '교육실',
      prep: '필기구',
      capacity: 15,
      coordinator: '박코디',
      active: false,
    ),
    const _AdminProgram(
      id: '7',
      name: '원예 치유',
      purpose: '스트레스',
      difficulty: '쉬움',
      duration: '60분',
      place: '정원',
      prep: '장갑',
      capacity: 12,
      coordinator: '김코디',
      active: true,
    ),
    const _AdminProgram(
      id: '8',
      name: '음악 감상',
      purpose: '수면',
      difficulty: '쉬움',
      duration: '45분',
      place: '문화실',
      prep: '-',
      capacity: 20,
      coordinator: '이코디',
      active: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _viewYear = _today.year;
    _viewMonth = _today.month;
  }

  String _dateStr(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  List<_AdminCalendarCell> _buildCalendarDays() {
    final int firstDay = DateTime(_viewYear, _viewMonth, 1).weekday % 7;
    final int daysInMonth = DateTime(_viewYear, _viewMonth + 1, 0).day;
    final int prevMonthDays = DateTime(_viewYear, _viewMonth, 0).day;

    final List<_AdminCalendarCell> cells = <_AdminCalendarCell>[];

    for (int i = firstDay - 1; i >= 0; i -= 1) {
      final int day = prevMonthDays - i;
      final int month = _viewMonth == 1 ? 12 : _viewMonth - 1;
      final int year = _viewMonth == 1 ? _viewYear - 1 : _viewYear;
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    for (int day = 1; day <= daysInMonth; day += 1) {
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: true,
          dateStr:
              '$_viewYear-${_viewMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    final int remaining = 42 - cells.length;
    for (int day = 1; day <= remaining; day += 1) {
      final int month = _viewMonth == 12 ? 1 : _viewMonth + 1;
      final int year = _viewMonth == 12 ? _viewYear + 1 : _viewYear;
      cells.add(
        _AdminCalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }

    return cells;
  }

  Map<int, _AdminScheduleStatus> _buildScheduleStatus() {
    final int daysInMonth = DateTime(_viewYear, _viewMonth + 1, 0).day;
    final Map<int, _AdminScheduleStatus> result = <int, _AdminScheduleStatus>{};

    for (int day = 1; day <= daysInMonth; day += 1) {
      final int dow = DateTime(_viewYear, _viewMonth, day).weekday % 7;
      if (dow == 0) {
        continue;
      }
      if (dow == 6) {
        result[day] = const _AdminScheduleStatus(
          count: 2,
          purposes: <String>['리듬', '스트레스'],
        );
      } else if (dow == 2 || dow == 4) {
        result[day] = const _AdminScheduleStatus(
          count: 3,
          purposes: <String>['스트레스', '수면', '사회활동'],
        );
      } else {
        result[day] = const _AdminScheduleStatus(
          count: 3,
          purposes: <String>['스트레스', '리듬', '사회활동'],
        );
      }
    }

    return result;
  }

  List<DateTime> _thisWeekDates() {
    final int dow = _today.weekday % 7;
    final DateTime start = _today.subtract(Duration(days: dow - 1));
    return List<DateTime>.generate(7, (int i) => start.add(Duration(days: i)));
  }

  int _weekNumber(DateTime date) {
    final DateTime first = DateTime(date.year, date.month, 1);
    return ((date.day + (first.weekday % 7)) / 7).ceil();
  }

  void _prevMonth() {
    setState(() {
      if (_viewMonth == 1) {
        _viewYear -= 1;
        _viewMonth = 12;
      } else {
        _viewMonth -= 1;
      }
    });
  }

  void _nextMonth() {
    setState(() {
      if (_viewMonth == 12) {
        _viewYear += 1;
        _viewMonth = 1;
      } else {
        _viewMonth += 1;
      }
    });
  }

  void _goToday() {
    setState(() {
      _viewYear = _today.year;
      _viewMonth = _today.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_AdminCalendarCell> calendarDays = _buildCalendarDays();
    final Map<int, _AdminScheduleStatus> scheduleStatus =
        _buildScheduleStatus();
    final List<DateTime> thisWeekDates = _thisWeekDates();
    final String todayStr = _dateStr(_today);
    final int totalSessions = scheduleStatus.values.fold<int>(
      0,
      (int a, _AdminScheduleStatus b) => a + b.count,
    );

    final List<_AdminProgram> filteredPrograms = _programs
        .where((_AdminProgram p) {
          if (_search.isNotEmpty && !p.name.contains(_search)) {
            return false;
          }
          if (_purposeFilter != '전체' && p.purpose != _purposeFilter) {
            return false;
          }
          return true;
        })
        .toList(growable: false);

    void openDate(String dateStr) {
      Navigator.pushNamed(context, '/admin/programs/detail?date=$dateStr');
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    '프로그램 관리',
                    style: AppTypography.title16.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF111827),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(2),
                    child: Row(
                      children: <Widget>[
                        InkWell(
                          onTap: () => setState(() => _viewMode = 'calendar'),
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _viewMode == 'calendar'
                                  ? Colors.white
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Center(
                              child: LucideIcon(
                                reactName: 'CalendarDays',
                                size: 15,
                                color: _viewMode == 'calendar'
                                    ? const Color(0xFF7C3AED)
                                    : const Color(0xFF9CA3AF),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _viewMode = 'list'),
                          borderRadius: BorderRadius.circular(6),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _viewMode == 'list'
                                  ? Colors.white
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(
                              Icons.view_list_rounded,
                              size: 16,
                              color: _viewMode == 'list'
                                  ? const Color(0xFF7C3AED)
                                  : const Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_viewMode == 'calendar') ...<Widget>[
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 32,
                      child: TextButton(
                        onPressed: _goToday,
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(
                            0xFF7C3AED,
                          ).withValues(alpha: 0.1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                        child: Text(
                          '오늘',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF7C3AED),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                _viewMode == 'calendar'
                    ? '날짜를 선택하여 세션을 등록·관리하세요'
                    : '총 ${_programs.length}개 프로그램',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        if (_viewMode == 'calendar') ...<Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: AppShadows.card,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  InkWell(
                    onTap: _prevMonth,
                    borderRadius: BorderRadius.circular(999),
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Center(
                        child: LucideIcon(
                          reactName: 'ChevronLeft',
                          size: 20,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    children: <Widget>[
                      Text(
                        '$_viewYear년 $_viewMonth월',
                        style: AppTypography.title16.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        '총 $totalSessions세션',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: _nextMonth,
                    borderRadius: BorderRadius.circular(999),
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Center(
                        child: LucideIcon(
                          reactName: 'ChevronRight',
                          size: 20,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Wrap(
              spacing: 10,
              runSpacing: 4,
              children: _purposeColors.entries
                  .map((MapEntry<String, Color> e) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: e.value,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          e.key,
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    );
                  })
                  .toList(growable: false),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppShadows.card,
              ),
              child: Column(
                children: <Widget>[
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFF3F4F6)),
                      ),
                    ),
                    child: Row(
                      children: List<Widget>.generate(_dayHeaders.length, (
                        int i,
                      ) {
                        final Color c = i == 0
                            ? const Color(0xFFDC2626)
                            : i == 6
                            ? const Color(0xFF2563EB)
                            : const Color(0xFF6B7280);
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              _dayHeaders[i],
                              textAlign: TextAlign.center,
                              style: AppTypography.body11.copyWith(color: c),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: calendarDays.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          childAspectRatio: 0.85,
                        ),
                    itemBuilder: (BuildContext context, int index) {
                      final _AdminCalendarCell cell = calendarDays[index];
                      final bool isToday = cell.dateStr == todayStr;
                      final _AdminScheduleStatus? info = cell.inMonth
                          ? scheduleStatus[cell.date]
                          : null;
                      final int dayOfWeek = index % 7;
                      final Color dayColor = isToday
                          ? Colors.white
                          : dayOfWeek == 0
                          ? const Color(0xFFDC2626)
                          : dayOfWeek == 6
                          ? const Color(0xFF2563EB)
                          : const Color(0xFF374151);

                      return Opacity(
                        opacity: cell.inMonth ? 1 : 0.3,
                        child: InkWell(
                          onTap: () => openDate(cell.dateStr),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isToday
                                  ? const Color(
                                      0xFF7C3AED,
                                    ).withValues(alpha: 0.04)
                                  : Colors.white,
                              border: const Border(
                                right: BorderSide(color: Color(0xFFF9FAFB)),
                                bottom: BorderSide(color: Color(0xFFF9FAFB)),
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? const Color(0xFF7C3AED)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${cell.date}',
                                      style: AppTypography.body12.copyWith(
                                        color: dayColor,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                if (cell.inMonth && info != null)
                                  Column(
                                    children: <Widget>[
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: info.purposes
                                            .take(3)
                                            .map((String p) {
                                              return Container(
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 1,
                                                    ),
                                                width: 5,
                                                height: 5,
                                                decoration: BoxDecoration(
                                                  color:
                                                      _purposeColors[p] ??
                                                      const Color(0xFF9CA3AF),
                                                  shape: BoxShape.circle,
                                                ),
                                              );
                                            })
                                            .toList(growable: false),
                                      ),
                                      Text(
                                        '${info.count}건',
                                        style: AppTypography.body10.copyWith(
                                          color: const Color(0xFF9CA3AF),
                                        ),
                                      ),
                                    ],
                                  )
                                else if (cell.inMonth)
                                  Container(
                                    width: 5,
                                    height: 5,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE5E7EB),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  '이번 주 일정',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  '${_today.month}월 ${_weekNumber(_today)}주차',
                  style: AppTypography.body11.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 98,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: thisWeekDates
                  .map((DateTime date) {
                    final String dateStr = _dateStr(date);
                    final String dayName = _dayHeaders[date.weekday % 7];
                    final bool isToday = dateStr == todayStr;
                    final _AdminScheduleStatus? info = date.month == _viewMonth
                        ? scheduleStatus[date.day]
                        : null;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () => openDate(dateStr),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: 72,
                          padding: const EdgeInsets.fromLTRB(0, 10, 0, 8),
                          decoration: BoxDecoration(
                            color: isToday
                                ? const Color(0xFF7C3AED)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: AppShadows.card,
                          ),
                          child: Column(
                            children: <Widget>[
                              Text(
                                dayName,
                                style: AppTypography.body10.copyWith(
                                  color: isToday
                                      ? Colors.white.withValues(alpha: 0.7)
                                      : const Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${date.day}',
                                style: AppTypography.title16.copyWith(
                                  color: isToday
                                      ? Colors.white
                                      : const Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 4),
                              if (info != null)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: info.purposes
                                      .take(3)
                                      .map((String p) {
                                        return Container(
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 1,
                                          ),
                                          width: 4,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: isToday
                                                ? Colors.white.withValues(
                                                    alpha: 0.7,
                                                  )
                                                : _purposeColors[p] ??
                                                      const Color(0xFF9CA3AF),
                                            shape: BoxShape.circle,
                                          ),
                                        );
                                      })
                                      .toList(growable: false),
                                )
                              else
                                Text(
                                  '—',
                                  style: AppTypography.body10.copyWith(
                                    color: isToday
                                        ? Colors.white.withValues(alpha: 0.6)
                                        : const Color(0xFFD1D5DB),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => openDate(todayStr),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                icon: const LucideIcon(
                  reactName: 'Calendar',
                  size: 18,
                  color: Colors.white,
                ),
                label: Text(
                  '오늘 일정 관리하기',
                  style: AppTypography.body14.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        ] else ...<Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              children: <Widget>[
                Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: AppShadows.card,
                  ),
                  child: Row(
                    children: <Widget>[
                      const LucideIcon(
                        reactName: 'Search',
                        size: 14,
                        color: Color(0xFF9CA3AF),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          onChanged: (String v) => setState(() => _search = v),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: '프로그램 검색',
                            hintStyle: AppTypography.body12.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                            isCollapsed: true,
                          ),
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 32,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: _purposeTags
                        .map((String tag) {
                          final bool selected = _purposeFilter == tag;
                          return Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: InkWell(
                              onTap: () => setState(() => _purposeFilter = tag),
                              borderRadius: BorderRadius.circular(999),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? const Color(0xFF7C3AED)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xFF7C3AED)
                                        : const Color(0xFFE5E7EB),
                                  ),
                                ),
                                child: Text(
                                  tag,
                                  style: AppTypography.body10.copyWith(
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF6B7280),
                                  ),
                                ),
                              ),
                            ),
                          );
                        })
                        .toList(growable: false),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              children: filteredPrograms
                  .map((_AdminProgram p) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Opacity(
                        opacity: p.active ? 1 : 0.5,
                        child: InkWell(
                          onTap: () => openDate(todayStr),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: AppShadows.card,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: Text(
                                        p.name,
                                        style: AppTypography.body14.copyWith(
                                          color: const Color(0xFF111827),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            _purposeColors[p.purpose] ??
                                            const Color(0xFF9CA3AF),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        p.purpose,
                                        style: AppTypography.body10.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: <Widget>[
                                    const LucideIcon(
                                      reactName: 'Clock',
                                      size: 9,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      p.duration,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const LucideIcon(
                                      reactName: 'MapPin',
                                      size: 9,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      p.place,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const LucideIcon(
                                      reactName: 'Users',
                                      size: 9,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      '${p.capacity}명',
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        '담당: ${p.coordinator}',
                                        style: AppTypography.body10.copyWith(
                                          color: const Color(0xFF6B7280),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: <Widget>[
                                    _adminPill(
                                      status: p.active ? 'normal' : 'pending',
                                      size: _AdminPillSize.small,
                                      label: p.active ? '활성' : '비활성',
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        '난이도: ${p.difficulty} · 준비물: ${p.prep}',
                                        style: AppTypography.body10.copyWith(
                                          color: const Color(0xFF9CA3AF),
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
                    );
                  })
                  .toList(growable: false),
            ),
          ),
        ],
      ],
    );
  }
}

class AdminProgramDetailReplacementScreen extends StatefulWidget {
  const AdminProgramDetailReplacementScreen({super.key, this.initialDate});

  final String? initialDate;

  @override
  State<AdminProgramDetailReplacementScreen> createState() =>
      _AdminProgramDetailReplacementScreenState();
}

class _AdminProgramDetailReplacementScreenState
    extends State<AdminProgramDetailReplacementScreen> {
  static const Map<String, Color> _purposeColors = <String, Color>{
    '스트레스': Color(0xFF7C3AED),
    '리듬': Color(0xFF0EA5E9),
    '수면': Color(0xFF6366F1),
    '사회활동': Color(0xFFF59E0B),
    '인지': Color(0xFFEC4899),
  };

  static const List<String> _timeSlots = <String>[
    '06:00',
    '06:30',
    '07:00',
    '07:30',
    '08:00',
    '08:30',
    '09:00',
    '09:30',
    '10:00',
    '10:30',
    '11:00',
    '11:30',
    '12:00',
    '13:00',
    '13:30',
    '14:00',
    '14:30',
    '15:00',
    '15:30',
    '16:00',
    '16:30',
    '17:00',
    '17:30',
    '18:00',
    '19:00',
    '19:30',
    '20:00',
    '20:30',
  ];

  final List<_ProgramTemplate> _templates = const <_ProgramTemplate>[
    _ProgramTemplate(
      name: '아침 명상',
      purpose: '스트레스',
      duration: '30분',
      place: '명상실',
      capacity: 20,
      coordinator: '이코디',
    ),
    _ProgramTemplate(
      name: '숲길 걷기',
      purpose: '리듬',
      duration: '60분',
      place: '치유숲',
      capacity: 25,
      coordinator: '이코디',
    ),
    _ProgramTemplate(
      name: '치유 요가',
      purpose: '수면',
      duration: '50분',
      place: '다목적실',
      capacity: 15,
      coordinator: '박코디',
    ),
    _ProgramTemplate(
      name: '자연식 요리',
      purpose: '사회활동',
      duration: '90분',
      place: '쿠킹홀',
      capacity: 12,
      coordinator: '김코디',
    ),
    _ProgramTemplate(
      name: '숲속 대화',
      purpose: '사회활동',
      duration: '60분',
      place: '쉼터',
      capacity: 20,
      coordinator: '이코디',
    ),
    _ProgramTemplate(
      name: '두뇌 활동',
      purpose: '인지',
      duration: '40분',
      place: '교육실',
      capacity: 15,
      coordinator: '박코디',
    ),
    _ProgramTemplate(
      name: '원예 치유',
      purpose: '스트레스',
      duration: '60분',
      place: '정원',
      capacity: 12,
      coordinator: '김코디',
    ),
    _ProgramTemplate(
      name: '음악 감상',
      purpose: '수면',
      duration: '45분',
      place: '문화실',
      capacity: 20,
      coordinator: '이코디',
    ),
  ];

  late final String _dateStr;
  late List<_AdminSessionRecord> _sessions;
  String? _editingId;
  bool _adding = false;
  _AdminSessionFormData _form = const _AdminSessionFormData();
  String? _deleteConfirmId;
  bool _showTemplates = false;
  bool _copiedToast = false;
  Timer? _toastTimer;

  bool get _isFormOpen => _adding || _editingId != null;

  @override
  void initState() {
    super.initState();
    final DateTime now = DateTime.now();
    _dateStr = _normalizeDate(widget.initialDate, now);
    _sessions = _seedSessionsForDate(_dateStr);
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    super.dispose();
  }

  String _normalizeDate(String? raw, DateTime fallback) {
    if (raw != null && raw.length == 10) {
      final DateTime? parsed = DateTime.tryParse(raw);
      if (parsed != null) {
        return '${parsed.year}-${parsed.month.toString().padLeft(2, '0')}-${parsed.day.toString().padLeft(2, '0')}';
      }
    }
    return '${fallback.year}-${fallback.month.toString().padLeft(2, '0')}-${fallback.day.toString().padLeft(2, '0')}';
  }

  List<_AdminSessionRecord> _seedSessionsForDate(String dateStr) {
    final DateTime date = DateTime.parse(dateStr);
    final int dow = date.weekday % 7;
    if (dow == 0) {
      return <_AdminSessionRecord>[];
    }

    List<_AdminSessionRecord> base(int w) {
      switch (w) {
        case 1:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '07:30',
              programName: '아침 명상',
              coordinator: '이코디',
              place: '명상실',
              capacity: 20,
              enrolled: 14,
              purpose: '스트레스',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '09:00',
              programName: '숲길 걷기',
              coordinator: '이코디',
              place: '치유숲',
              capacity: 25,
              enrolled: 18,
              purpose: '리듬',
            ),
            _AdminSessionRecord(
              id: '$dateStr-3',
              time: '14:00',
              programName: '자연식 요리',
              coordinator: '김코디',
              place: '쿠킹홀',
              capacity: 12,
              enrolled: 10,
              purpose: '사회활동',
            ),
          ];
        case 2:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '07:30',
              programName: '아침 명상',
              coordinator: '이코디',
              place: '명상실',
              capacity: 20,
              enrolled: 16,
              purpose: '스트레스',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '11:00',
              programName: '치유 요가',
              coordinator: '박코디',
              place: '다목적실',
              capacity: 15,
              enrolled: 12,
              purpose: '수면',
            ),
          ];
        case 3:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '07:30',
              programName: '아침 명상',
              coordinator: '이코디',
              place: '명상실',
              capacity: 20,
              enrolled: 15,
              purpose: '스트레스',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '09:00',
              programName: '숲길 걷기',
              coordinator: '이코디',
              place: '치유숲',
              capacity: 25,
              enrolled: 20,
              purpose: '리듬',
            ),
            _AdminSessionRecord(
              id: '$dateStr-3',
              time: '14:00',
              programName: '자연식 요리',
              coordinator: '김코디',
              place: '쿠킹홀',
              capacity: 12,
              enrolled: 8,
              purpose: '사회활동',
            ),
          ];
        case 4:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '07:30',
              programName: '아침 명상',
              coordinator: '이코디',
              place: '명상실',
              capacity: 20,
              enrolled: 13,
              purpose: '스트레스',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '11:00',
              programName: '치유 요가',
              coordinator: '박코디',
              place: '다목적실',
              capacity: 15,
              enrolled: 14,
              purpose: '수면',
            ),
            _AdminSessionRecord(
              id: '$dateStr-3',
              time: '16:00',
              programName: '숲속 대화',
              coordinator: '이코디',
              place: '쉼터',
              capacity: 20,
              enrolled: 11,
              purpose: '사회활동',
            ),
          ];
        case 5:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '07:30',
              programName: '아침 명상',
              coordinator: '이코디',
              place: '명상실',
              capacity: 20,
              enrolled: 12,
              purpose: '스트레스',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '09:00',
              programName: '숲길 걷기',
              coordinator: '이코디',
              place: '치유숲',
              capacity: 25,
              enrolled: 22,
              purpose: '리듬',
            ),
            _AdminSessionRecord(
              id: '$dateStr-3',
              time: '14:00',
              programName: '두뇌 활동',
              coordinator: '박코디',
              place: '교육실',
              capacity: 15,
              enrolled: 9,
              purpose: '인지',
            ),
          ];
        case 6:
          return <_AdminSessionRecord>[
            _AdminSessionRecord(
              id: '$dateStr-1',
              time: '09:00',
              programName: '숲길 걷기',
              coordinator: '이코디',
              place: '치유숲',
              capacity: 25,
              enrolled: 19,
              purpose: '리듬',
            ),
            _AdminSessionRecord(
              id: '$dateStr-2',
              time: '14:00',
              programName: '원예 치유',
              coordinator: '김코디',
              place: '정원',
              capacity: 12,
              enrolled: 7,
              purpose: '스트레스',
            ),
          ];
        default:
          return <_AdminSessionRecord>[];
      }
    }

    return base(dow);
  }

  String _formatKorDate(String dateStr) {
    final DateTime d = DateTime.parse(dateStr);
    const List<String> dayNames = <String>['일', '월', '화', '수', '목', '금', '토'];
    return '${d.year}년 ${d.month}월 ${d.day}일 (${dayNames[d.weekday % 7]})';
  }

  void _startAdd() {
    setState(() {
      _form = const _AdminSessionFormData();
      _adding = true;
      _editingId = null;
      _deleteConfirmId = null;
    });
  }

  void _startEdit(_AdminSessionRecord session) {
    setState(() {
      _form = _AdminSessionFormData(
        time: session.time,
        programName: session.programName,
        coordinator: session.coordinator,
        place: session.place,
        capacity: session.capacity,
        purpose: session.purpose,
        memo: session.memo ?? '',
      );
      _editingId = session.id;
      _adding = false;
      _deleteConfirmId = null;
    });
  }

  void _applyTemplate(_ProgramTemplate template) {
    setState(() {
      _form = _form.copyWith(
        programName: template.name,
        coordinator: template.coordinator,
        place: template.place,
        capacity: template.capacity,
        purpose: template.purpose,
      );
      _showTemplates = false;
    });
  }

  void _saveSession() {
    if (_form.programName.trim().isEmpty || _form.time.isEmpty) {
      return;
    }

    setState(() {
      if (_editingId != null) {
        _sessions = _sessions
            .map((_AdminSessionRecord s) {
              if (s.id != _editingId) {
                return s;
              }
              return s.copyWith(
                time: _form.time,
                programName: _form.programName.trim(),
                coordinator: _form.coordinator.trim(),
                place: _form.place.trim(),
                capacity: _form.capacity,
                purpose: _form.purpose,
                memo: _form.memo.trim().isEmpty ? null : _form.memo.trim(),
              );
            })
            .toList(growable: false);
        _editingId = null;
      } else {
        _sessions = <_AdminSessionRecord>[
          ..._sessions,
          _AdminSessionRecord(
            id: '$_dateStr-${DateTime.now().millisecondsSinceEpoch}',
            time: _form.time,
            programName: _form.programName.trim(),
            coordinator: _form.coordinator.trim(),
            place: _form.place.trim(),
            capacity: _form.capacity,
            enrolled: 0,
            purpose: _form.purpose,
            memo: _form.memo.trim().isEmpty ? null : _form.memo.trim(),
          ),
        ];
        _adding = false;
      }
      _form = const _AdminSessionFormData();
    });
  }

  void _cancelForm() {
    setState(() {
      _editingId = null;
      _adding = false;
      _showTemplates = false;
      _form = const _AdminSessionFormData();
    });
  }

  void _deleteSession(String id) {
    setState(() {
      _sessions = _sessions
          .where((_AdminSessionRecord s) => s.id != id)
          .toList(growable: false);
      _deleteConfirmId = null;
      if (_editingId == id) {
        _editingId = null;
      }
    });
  }

  void _copyDaySchedule() {
    _toastTimer?.cancel();
    setState(() {
      _copiedToast = true;
    });
    _toastTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted) {
        return;
      }
      setState(() {
        _copiedToast = false;
      });
    });
  }

  List<_AdminSessionRecord> _sortedSessions() {
    final List<_AdminSessionRecord> copy = List<_AdminSessionRecord>.from(
      _sessions,
    );
    copy.sort(
      (_AdminSessionRecord a, _AdminSessionRecord b) =>
          a.time.compareTo(b.time),
    );
    return copy;
  }

  @override
  Widget build(BuildContext context) {
    final List<_AdminSessionRecord> sorted = _sortedSessions();

    return Stack(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 56, bottom: 84),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: <Widget>[
              if (sorted.isEmpty && !_isFormOpen)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    children: <Widget>[
                      const Icon(
                        Icons.event_available,
                        size: 28,
                        color: Color(0xFFD1D5DB),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '등록된 세션이 없습니다',
                        style: AppTypography.body13.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(height: 4),
                      InkWell(
                        onTap: _startAdd,
                        child: Text(
                          '세션 추가하기',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF7C3AED),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ...sorted.map((_AdminSessionRecord s) {
                final int percent = s.capacity == 0
                    ? 0
                    : ((s.enrolled / s.capacity) * 100).round();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _editingId == s.id
                      ? _buildSessionForm()
                      : Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: AppShadows.card,
                          ),
                          child: Column(
                            children: <Widget>[
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  SizedBox(
                                    width: 54,
                                    child: Text(
                                      s.time,
                                      style: AppTypography.title16.copyWith(
                                        color: const Color(0xFF111827),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.only(left: 10),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          left: BorderSide(
                                            color:
                                                _purposeColors[s.purpose] ??
                                                const Color(0xFF9CA3AF),
                                            width: 3,
                                          ),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Row(
                                            children: <Widget>[
                                              Expanded(
                                                child: Text(
                                                  s.programName,
                                                  style: AppTypography.body14
                                                      .copyWith(
                                                        color: const Color(
                                                          0xFF111827,
                                                        ),
                                                      ),
                                                ),
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      _purposeColors[s
                                                          .purpose] ??
                                                      const Color(0xFF9CA3AF),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        999,
                                                      ),
                                                ),
                                                child: Text(
                                                  s.purpose,
                                                  style: AppTypography.body10
                                                      .copyWith(
                                                        color: Colors.white,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: <Widget>[
                                              const LucideIcon(
                                                reactName: 'MapPin',
                                                size: 9,
                                                color: Color(0xFF6B7280),
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                s.place,
                                                style: AppTypography.body10
                                                    .copyWith(
                                                      color: const Color(
                                                        0xFF6B7280,
                                                      ),
                                                    ),
                                              ),
                                              const SizedBox(width: 10),
                                              const LucideIcon(
                                                reactName: 'Users',
                                                size: 9,
                                                color: Color(0xFF6B7280),
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                '${s.enrolled}/${s.capacity}명',
                                                style: AppTypography.body10
                                                    .copyWith(
                                                      color: const Color(
                                                        0xFF6B7280,
                                                      ),
                                                    ),
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  '담당: ${s.coordinator}',
                                                  style: AppTypography.body10
                                                      .copyWith(
                                                        color: const Color(
                                                          0xFF6B7280,
                                                        ),
                                                      ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                            child: LinearProgressIndicator(
                                              value: s.capacity == 0
                                                  ? 0
                                                  : (s.enrolled / s.capacity),
                                              minHeight: 4,
                                              backgroundColor: const Color(
                                                0xFFF3F4F6,
                                              ),
                                              color: percent > 90
                                                  ? const Color(0xFFDC2626)
                                                  : (_purposeColors[s
                                                            .purpose] ??
                                                        const Color(
                                                          0xFF9CA3AF,
                                                        )),
                                            ),
                                          ),
                                          if (s.memo != null &&
                                              s.memo!.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 6,
                                              ),
                                              child: Text(
                                                '💬 ${s.memo!}',
                                                style: AppTypography.body10
                                                    .copyWith(
                                                      color: const Color(
                                                        0xFF9CA3AF,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    children: <Widget>[
                                      InkWell(
                                        onTap: () => _startEdit(s),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF3F4F6),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: const Center(
                                            child: Icon(
                                              Icons.edit_outlined,
                                              size: 14,
                                              color: Color(0xFF6B7280),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      InkWell(
                                        onTap: () => setState(
                                          () => _deleteConfirmId = s.id,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFEF2F2),
                                            borderRadius: BorderRadius.circular(
                                              999,
                                            ),
                                          ),
                                          child: const Center(
                                            child: Icon(
                                              Icons.delete_outline,
                                              size: 14,
                                              color: Color(0xFFDC2626),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              if (_deleteConfirmId == s.id)
                                Container(
                                  margin: const EdgeInsets.only(top: 12),
                                  padding: const EdgeInsets.only(top: 12),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: Color(0xFFF3F4F6)),
                                    ),
                                  ),
                                  child: Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          '이 세션을 삭제할까요?',
                                          style: AppTypography.body11.copyWith(
                                            color: const Color(0xFFDC2626),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      SizedBox(
                                        height: 28,
                                        child: OutlinedButton(
                                          onPressed: () => setState(
                                            () => _deleteConfirmId = null,
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            side: const BorderSide(
                                              color: Color(0xFFE5E7EB),
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                          ),
                                          child: Text(
                                            '취소',
                                            style: AppTypography.body11
                                                .copyWith(
                                                  color: const Color(
                                                    0xFF374151,
                                                  ),
                                                ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      SizedBox(
                                        height: 28,
                                        child: ElevatedButton(
                                          onPressed: () => _deleteSession(s.id),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFFDC2626,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            elevation: 0,
                                          ),
                                          child: Text(
                                            '삭제',
                                            style: AppTypography.body11
                                                .copyWith(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                );
              }),
              if (_adding) _buildSessionForm(),
            ],
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () => Navigator.pushNamed(context, '/admin/programs'),
                  borderRadius: BorderRadius.circular(999),
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ChevronLeft',
                        size: 22,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _formatKorDate(_dateStr),
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        '세션 ${_sessions.length}건 등록',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 32,
                  child: OutlinedButton.icon(
                    onPressed: _copyDaySchedule,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                    ),
                    icon: const LucideIcon(
                      reactName: 'Copy',
                      size: 12,
                      color: Color(0xFF374151),
                    ),
                    label: Text(
                      '복사',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_copiedToast)
          Positioned(
            top: 64,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppShadows.emphasis,
                ),
                child: Text(
                  '일정이 클립보드에 복사되었습니다',
                  style: AppTypography.body12.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: _startAdd,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      icon: const LucideIcon(
                        reactName: 'Plus',
                        size: 18,
                        color: Colors.white,
                      ),
                      label: Text(
                        '세션 추가',
                        style: AppTypography.body14.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _startAdd();
                      setState(() {
                        _showTemplates = true;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    icon: const Icon(
                      Icons.event_note_outlined,
                      size: 16,
                      color: Color(0xFF374151),
                    ),
                    label: Text(
                      '템플릿',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSessionForm() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: AppShadows.emphasis,
        border: Border.all(
          color: const Color(0xFF7C3AED).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (_showTemplates) ...<Widget>[
            Container(
              padding: const EdgeInsets.only(bottom: 10),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFFF3F4F6))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        '프로그램 템플릿 선택',
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () => setState(() => _showTemplates = false),
                        child: Text(
                          '직접 입력',
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.55,
                    children: _templates
                        .map((_ProgramTemplate t) {
                          return InkWell(
                            onTap: () => _applyTemplate(t),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F8FA),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    t.name,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${t.duration} · ${t.place}',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        })
                        .toList(growable: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            children: <Widget>[
              const LucideIcon(
                reactName: 'Clock',
                size: 14,
                color: Color(0xFF9CA3AF),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _form.time,
                      isExpanded: true,
                      items: _timeSlots
                          .map((String t) {
                            return DropdownMenuItem<String>(
                              value: t,
                              child: Text(
                                t,
                                style: AppTypography.body13.copyWith(
                                  color: const Color(0xFF111827),
                                ),
                              ),
                            );
                          })
                          .toList(growable: false),
                      onChanged: (String? v) {
                        if (v == null) {
                          return;
                        }
                        setState(() => _form = _form.copyWith(time: v));
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: TextEditingController(text: _form.programName)
              ..selection = TextSelection.collapsed(
                offset: _form.programName.length,
              ),
            onChanged: (String v) =>
                setState(() => _form = _form.copyWith(programName: v)),
            decoration: InputDecoration(
              hintText: '프로그램명 (예: 아침 명상)',
              hintStyle: AppTypography.body13.copyWith(
                color: const Color(0xFFD1D5DB),
              ),
              filled: true,
              fillColor: const Color(0xFFF7F8FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '목적 태그',
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _purposeColors.entries
                .map((MapEntry<String, Color> e) {
                  final bool selected = _form.purpose == e.key;
                  return InkWell(
                    onTap: () =>
                        setState(() => _form = _form.copyWith(purpose: e.key)),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? e.value
                            : e.value.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        e.key,
                        style: AppTypography.body10.copyWith(
                          color: selected ? Colors.white : e.value,
                        ),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '장소',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: TextEditingController(text: _form.place)
                        ..selection = TextSelection.collapsed(
                          offset: _form.place.length,
                        ),
                      onChanged: (String v) =>
                          setState(() => _form = _form.copyWith(place: v)),
                      decoration: InputDecoration(
                        hintText: '장소',
                        hintStyle: AppTypography.body12.copyWith(
                          color: const Color(0xFFD1D5DB),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF7F8FA),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                      ),
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '담당',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: TextEditingController(text: _form.coordinator)
                        ..selection = TextSelection.collapsed(
                          offset: _form.coordinator.length,
                        ),
                      onChanged: (String v) => setState(
                        () => _form = _form.copyWith(coordinator: v),
                      ),
                      decoration: InputDecoration(
                        hintText: '코디네이터',
                        hintStyle: AppTypography.body12.copyWith(
                          color: const Color(0xFFD1D5DB),
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF7F8FA),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                      ),
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '정원',
            style: AppTypography.body10.copyWith(
              color: const Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 100,
            child: TextField(
              controller: TextEditingController(text: '${_form.capacity}')
                ..selection = TextSelection.collapsed(
                  offset: '${_form.capacity}'.length,
                ),
              keyboardType: TextInputType.number,
              onChanged: (String v) {
                final int parsed = int.tryParse(v) ?? 1;
                setState(
                  () => _form = _form.copyWith(
                    capacity: parsed <= 0 ? 1 : parsed,
                  ),
                );
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF7F8FA),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
              ),
              style: AppTypography.body12.copyWith(
                color: const Color(0xFF111827),
              ),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: TextEditingController(text: _form.memo)
              ..selection = TextSelection.collapsed(offset: _form.memo.length),
            onChanged: (String v) =>
                setState(() => _form = _form.copyWith(memo: v)),
            minLines: 2,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: '운영 메모 (선택)',
              hintStyle: AppTypography.body12.copyWith(
                color: const Color(0xFFD1D5DB),
              ),
              filled: true,
              fillColor: const Color(0xFFF7F8FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF374151),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton.icon(
                    onPressed: _form.programName.trim().isEmpty
                        ? null
                        : _saveSession,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7C3AED),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    icon: const LucideIcon(
                      reactName: 'Check',
                      size: 14,
                      color: Colors.white,
                    ),
                    label: Text(
                      '저장',
                      style: AppTypography.body13.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                height: 40,
                child: OutlinedButton.icon(
                  onPressed: _cancelForm,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  icon: const LucideIcon(
                    reactName: 'X',
                    size: 14,
                    color: Color(0xFF6B7280),
                  ),
                  label: Text(
                    '취소',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdminNotice {
  const _AdminNotice({
    required this.id,
    required this.title,
    required this.status,
    required this.target,
    required this.pinned,
    required this.date,
  });

  final String id;
  final String title;
  final String status;
  final String target;
  final bool pinned;
  final String date;
}

class _AdminInquiry {
  const _AdminInquiry({
    required this.id,
    required this.title,
    required this.category,
    required this.status,
    required this.priority,
    required this.assignee,
    required this.time,
  });

  final String id;
  final String title;
  final String category;
  final String status;
  final String priority;
  final String assignee;
  final String time;
}

class _AdminComment {
  const _AdminComment({
    required this.id,
    required this.author,
    required this.content,
    required this.post,
    required this.time,
    required this.flagged,
  });

  final String id;
  final String author;
  final String content;
  final String post;
  final String time;
  final bool flagged;
}

class _AdminCoordinator {
  const _AdminCoordinator({
    required this.name,
    required this.role,
    required this.groups,
    required this.status,
  });

  final String name;
  final String role;
  final String groups;
  final String status;
}

class _AdminCalendarCell {
  const _AdminCalendarCell({
    required this.date,
    required this.inMonth,
    required this.dateStr,
  });

  final int date;
  final bool inMonth;
  final String dateStr;
}

class _AdminProgram {
  const _AdminProgram({
    required this.id,
    required this.name,
    required this.purpose,
    required this.difficulty,
    required this.duration,
    required this.place,
    required this.prep,
    required this.capacity,
    required this.coordinator,
    required this.active,
  });

  final String id;
  final String name;
  final String purpose;
  final String difficulty;
  final String duration;
  final String place;
  final String prep;
  final int capacity;
  final String coordinator;
  final bool active;
}

class _AdminScheduleStatus {
  const _AdminScheduleStatus({required this.count, required this.purposes});

  final int count;
  final List<String> purposes;
}

class _AdminMenuItemRecord {
  const _AdminMenuItemRecord({
    required this.id,
    required this.meal,
    required this.name,
    required this.allergens,
    required this.nutrition,
    this.memo,
  });

  final String id;
  final String meal;
  final String name;
  final List<String> allergens;
  final List<String> nutrition;
  final String? memo;

  _AdminMenuItemRecord copyWith({
    String? meal,
    String? name,
    List<String>? allergens,
    List<String>? nutrition,
    String? memo,
  }) {
    return _AdminMenuItemRecord(
      id: id,
      meal: meal ?? this.meal,
      name: name ?? this.name,
      allergens: allergens ?? this.allergens,
      nutrition: nutrition ?? this.nutrition,
      memo: memo,
    );
  }
}

class _AdminMenuFormData {
  const _AdminMenuFormData({
    this.meal = '아침',
    this.name = '',
    this.allergens = const <String>[],
    this.nutrition = const <String>[],
    this.memo = '',
  });

  final String meal;
  final String name;
  final List<String> allergens;
  final List<String> nutrition;
  final String memo;

  _AdminMenuFormData copyWith({
    String? meal,
    String? name,
    List<String>? allergens,
    List<String>? nutrition,
    String? memo,
  }) {
    return _AdminMenuFormData(
      meal: meal ?? this.meal,
      name: name ?? this.name,
      allergens: allergens ?? this.allergens,
      nutrition: nutrition ?? this.nutrition,
      memo: memo ?? this.memo,
    );
  }
}

class _AdminSessionRecord {
  const _AdminSessionRecord({
    required this.id,
    required this.time,
    required this.programName,
    required this.coordinator,
    required this.place,
    required this.capacity,
    required this.enrolled,
    required this.purpose,
    this.memo,
  });

  final String id;
  final String time;
  final String programName;
  final String coordinator;
  final String place;
  final int capacity;
  final int enrolled;
  final String purpose;
  final String? memo;

  _AdminSessionRecord copyWith({
    String? time,
    String? programName,
    String? coordinator,
    String? place,
    int? capacity,
    int? enrolled,
    String? purpose,
    String? memo,
  }) {
    return _AdminSessionRecord(
      id: id,
      time: time ?? this.time,
      programName: programName ?? this.programName,
      coordinator: coordinator ?? this.coordinator,
      place: place ?? this.place,
      capacity: capacity ?? this.capacity,
      enrolled: enrolled ?? this.enrolled,
      purpose: purpose ?? this.purpose,
      memo: memo,
    );
  }
}

class _AdminSessionFormData {
  const _AdminSessionFormData({
    this.time = '09:00',
    this.programName = '',
    this.coordinator = '',
    this.place = '',
    this.capacity = 20,
    this.purpose = '스트레스',
    this.memo = '',
  });

  final String time;
  final String programName;
  final String coordinator;
  final String place;
  final int capacity;
  final String purpose;
  final String memo;

  _AdminSessionFormData copyWith({
    String? time,
    String? programName,
    String? coordinator,
    String? place,
    int? capacity,
    String? purpose,
    String? memo,
  }) {
    return _AdminSessionFormData(
      time: time ?? this.time,
      programName: programName ?? this.programName,
      coordinator: coordinator ?? this.coordinator,
      place: place ?? this.place,
      capacity: capacity ?? this.capacity,
      purpose: purpose ?? this.purpose,
      memo: memo ?? this.memo,
    );
  }
}

class _ProgramTemplate {
  const _ProgramTemplate({
    required this.name,
    required this.purpose,
    required this.duration,
    required this.place,
    required this.capacity,
    required this.coordinator,
  });

  final String name;
  final String purpose;
  final String duration;
  final String place;
  final int capacity;
  final String coordinator;
}

enum _AdminPillSize { normal, small }

Widget _adminTinyAction({
  required String label,
  required IconData icon,
  bool danger = false,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: danger ? const Color(0xFFFEF2F2) : const Color(0xFFF3F4F6),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          icon,
          size: 10,
          color: danger ? const Color(0xFFDC2626) : const Color(0xFF374151),
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: AppTypography.body10.copyWith(
            color: danger ? const Color(0xFFDC2626) : const Color(0xFF374151),
          ),
        ),
      ],
    ),
  );
}

Widget _priorityPill(String priority) {
  final ({Color bg, Color text, String label}) data = switch (priority) {
    'high' => (
      bg: const Color(0xFFFEF2F2),
      text: const Color(0xFFDC2626),
      label: '높음',
    ),
    'medium' => (
      bg: const Color(0xFFFFF7ED),
      text: const Color(0xFFEA580C),
      label: '보통',
    ),
    _ => (
      bg: const Color(0xFFEFF6FF),
      text: const Color(0xFF2563EB),
      label: '낮음',
    ),
  };

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: data.bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      data.label,
      style: AppTypography.body10.copyWith(color: data.text),
    ),
  );
}

Widget _adminPill({
  required String status,
  _AdminPillSize size = _AdminPillSize.normal,
  String? label,
}) {
  final ({Color bg, Color dot, String label}) data = switch (status) {
    'published' => (
      bg: const Color(0xFFE8F5EE),
      dot: const Color(0xFF1B7A4B),
      label: '게시',
    ),
    'reserved' => (
      bg: const Color(0xFFE0F2FE),
      dot: const Color(0xFF0EA5E9),
      label: '예약',
    ),
    'temp' => (
      bg: const Color(0xFFF3F4F6),
      dot: const Color(0xFF6B7280),
      label: '임시',
    ),
    'pending' => (
      bg: const Color(0xFFFFF1E8),
      dot: const Color(0xFFEA580C),
      label: '대기',
    ),
    'processing' => (
      bg: const Color(0xFFE0F2FE),
      dot: const Color(0xFF0EA5E9),
      label: '처리중',
    ),
    'closed' => (
      bg: const Color(0xFFE8F5EE),
      dot: const Color(0xFF1B7A4B),
      label: '종료',
    ),
    'submitted' => (
      bg: const Color(0xFFE0F2FE),
      dot: const Color(0xFF0EA5E9),
      label: '제출',
    ),
    'completed' => (
      bg: const Color(0xFFE8F5EE),
      dot: const Color(0xFF1B7A4B),
      label: '완료',
    ),
    'normal' => (
      bg: const Color(0xFFE8F5EE),
      dot: const Color(0xFF1B7A4B),
      label: '정상',
    ),
    _ => (
      bg: const Color(0xFFF3F4F6),
      dot: const Color(0xFF6B7280),
      label: status,
    ),
  };

  final bool small = size == _AdminPillSize.small;

  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: small ? 8 : 10,
      vertical: small ? 3 : 4,
    ),
    decoration: BoxDecoration(
      color: data.bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: data.dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label ?? data.label,
          style: (small ? AppTypography.body10 : AppTypography.body11).copyWith(
            color: data.dot,
          ),
        ),
      ],
    ),
  );
}
