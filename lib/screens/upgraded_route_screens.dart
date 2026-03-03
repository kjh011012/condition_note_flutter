import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../components/lucide_icon.dart';
import '../data/village_mock_data.dart';
import '../design_system/colors.dart';
import '../design_system/radii.dart';
import '../design_system/shadows.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';
import 'elder_mode_upgrade_screens.dart';
import 'admin_exact_replacement_screens.dart';

Widget? buildUpgradedRouteScreen({required String path, required Uri uri}) {
  if (path == '/select-role') {
    return const RoleSelectUpgradeScreen();
  }

  if (path == '/explore') {
    return const ExploreHomeUpgradeScreen();
  }
  if (path.startsWith('/explore/village/')) {
    final String villageId = path.replaceFirst('/explore/village/', '');
    return VillageDetailUpgradeScreen(villageId: villageId);
  }
  if (path.startsWith('/explore/program/')) {
    final String programId = path.replaceFirst('/explore/program/', '');
    return ProgramDetailUpgradeScreen(programId: programId);
  }
  if (path.startsWith('/explore/booking/')) {
    final String programId = path.replaceFirst('/explore/booking/', '');
    return BookingUpgradeScreen(programId: programId);
  }
  if (path == '/explore/bookings') {
    return const MyBookingsUpgradeScreen();
  }

  if (path == '/village') {
    return const VillageDashboardUpgradeScreen();
  }
  if (path == '/village/schedule') {
    return const VillageScheduleUpgradeScreen();
  }
  if (path == '/village/meal') {
    return const VillageMealUpgradeScreen();
  }
  if (path == '/village/room') {
    return const VillageRoomUpgradeScreen();
  }
  if (path == '/village/notices') {
    return const VillageNoticesUpgradeScreen();
  }
  if (path == '/village/inquiry') {
    return const VillageInquiryUpgradeScreen();
  }
  if (path == '/village/entrance') {
    return const VillageEntranceUpgradeScreen();
  }
  if (path == '/village/select') {
    return const ParticipationSelectUpgradeScreen();
  }
  if (path == '/village/history') {
    return const ParticipationHistoryUpgradeScreen();
  }
  if (path == '/village/completion') {
    return const VillageCompletionUpgradeScreen();
  }

  if (path == '/guardian') {
    return const GuardianHomeUpgradeScreen();
  }
  if (path == '/guardian/trends') {
    return const GuardianTrendsUpgradeScreen();
  }
  if (path == '/guardian/risk' || path == '/guardian/alerts') {
    return const GuardianRiskUpgradeScreen();
  }
  if (path == '/guardian/report') {
    return const GuardianReportUpgradeScreen();
  }
  if (path == '/guardian/programs') {
    return const GuardianProgramsUpgradeScreen();
  }
  if (path == '/guardian/inquiry') {
    return const GuardianInquiryUpgradeScreen();
  }
  if (path == '/guardian/consent') {
    return const GuardianConsentUpgradeScreen();
  }
  if (path == '/guardian/settings') {
    return const GuardianSettingsUpgradeScreen();
  }
  if (path == '/guardian/access-expired') {
    return const GuardianAccessExpiredUpgradeScreen();
  }

  if (path == '/coord') {
    return const CoordHomeUpgradeScreen();
  }
  if (path == '/coord/camp-select') {
    return const CoordCampSelectUpgradeScreen();
  }
  if (path == '/coord/sessions') {
    return const CoordSessionsUpgradeScreen();
  }
  if (path == '/coord/check-report') {
    return const CoordCheckReportUpgradeScreen();
  }
  if (path == '/coord/participants') {
    return const CoordParticipantsUpgradeScreen();
  }
  if (path == '/coord/participant-detail' || path == '/coord/record') {
    return const CoordParticipantDetailUpgradeScreen();
  }
  if (path == '/coord/issues' ||
      path == '/coord/issues/create' ||
      path == '/coord/escalate' ||
      path == '/coord/guardian-inquiries') {
    return const CoordIssuesUpgradeScreen();
  }
  if (path == '/coord/alerts') {
    return const CoordAlertsUpgradeScreen();
  }
  if (path == '/coord/settings') {
    return const CoordSettingsUpgradeScreen();
  }

  if (path == '/admin') {
    return const AdminDashboardUpgradeScreen();
  }
  if (path == '/admin/participants') {
    return const AdminParticipantsUpgradeScreen();
  }
  if (path == '/admin/programs') {
    return const AdminProgramsReplacementScreen();
  }
  if (path == '/admin/programs/detail') {
    return AdminProgramDetailReplacementScreen(
      initialDate: uri.queryParameters['date'],
    );
  }
  if (path == '/admin/menu') {
    return const AdminMenuReplacementScreen();
  }
  if (path == '/admin/menu/detail') {
    return AdminMenuDetailReplacementScreen(
      initialDate: uri.queryParameters['date'],
    );
  }
  if (path == '/admin/rooms/detail' || path.startsWith('/admin/rooms/')) {
    final String roomId = path == '/admin/rooms/detail'
        ? (uri.queryParameters['id'] ?? '1-202')
        : path.replaceFirst('/admin/rooms/', '');
    return AdminRoomDetailUpgradeScreen(roomId: roomId);
  }
  if (path == '/admin/rooms') {
    return const AdminRoomsUpgradeScreen();
  }
  if (path == '/admin/more') {
    return const AdminMoreReplacementScreen();
  }
  if (path == '/admin/bookings') {
    return const AdminBookingsUpgradeScreen();
  }
  if (path == '/admin/data-stats') {
    return const AdminDataStatsUpgradeScreen();
  }
  if (path == '/admin/check-review') {
    return const AdminCheckReviewUpgradeScreen();
  }
  if (path == '/admin/analytics') {
    return const AdminDashboardUpgradeScreen();
  }

  if (path == '/elder') {
    return const ElderHomeUpgradeScreen();
  }
  if (path == '/elder/check') {
    return const ElderCheckUpgradeScreen();
  }
  if (path == '/elder/report') {
    return const ElderReportUpgradeScreen();
  }
  if (path == '/elder/explore') {
    return const ElderExploreUpgradeScreen();
  }
  if (path == '/elder/more') {
    return const ElderMoreUpgradeScreen();
  }

  final _StaticFeatureConfig? staticConfig = _buildStaticConfig(path);
  if (staticConfig != null) {
    return _StaticFeatureUpgradeScreen(config: staticConfig);
  }

  return null;
}

_StaticFeatureConfig? _buildStaticConfig(String path) {
  switch (path) {
    case '/guardian/trends':
      return _StaticFeatureConfig(
        title: '변화 추이',
        subtitle: '7일/30일/90일 비교 차트',
        accent: const Color(0xFFEA580C),
        stats: const <_StatData>[
          _StatData(label: '수면 평균', value: '67', tone: _StatTone.info),
          _StatData(label: '스트레스', value: '46', tone: _StatTone.warning),
          _StatData(label: '리듬', value: '71', tone: _StatTone.success),
        ],
        bullets: const <String>[
          '수면 회복 점수가 최근 3일 하락',
          '스트레스는 오전 시간대 변동 폭 확대',
          '생체리듬은 비교적 안정 구간 유지',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '위험 신호 보기', path: '/guardian/risk'),
          _ActionData(label: '주간 리포트 열기', path: '/guardian/report'),
        ],
      );
    case '/guardian/risk':
    case '/guardian/alerts':
      return _StaticFeatureConfig(
        title: '위험 신호 상세',
        subtitle: '관리 필요 트리거 타임라인',
        accent: const Color(0xFFDC2626),
        stats: const <_StatData>[
          _StatData(label: '관리필요', value: '1건', tone: _StatTone.danger),
          _StatData(label: '주의', value: '2건', tone: _StatTone.warning),
          _StatData(label: '미확인', value: '2건', tone: _StatTone.info),
        ],
        bullets: const <String>[
          '수면 점수 3일 연속 하락 (62→58→55)',
          '스트레스 지수 일시 급등 후 저녁 회복',
          '프로그램 2회 연속 불참 이력 감지',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '코디네이터 문의', path: '/guardian/inquiry'),
          _ActionData(label: '홈으로', path: '/guardian'),
        ],
      );
    case '/guardian/report':
      return _StaticFeatureConfig(
        title: '주간/월간 리포트',
        subtitle: '생활 지표 요약 + 권장 액션',
        accent: const Color(0xFF1B7A4B),
        stats: const <_StatData>[
          _StatData(label: '수면 회복', value: '67', tone: _StatTone.info),
          _StatData(label: '스트레스', value: '46', tone: _StatTone.warning),
          _StatData(label: '활동량', value: '양호', tone: _StatTone.success),
        ],
        bullets: const <String>[
          '주간 평균 수면: 6.7시간',
          '프로그램 참여율: 82%',
          '다음 주 권장: 취침 루틴 고정 + 아침 산책',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '리포트 공유', path: '/guardian/report'),
          _ActionData(label: '참여 현황', path: '/guardian/programs'),
        ],
      );
    case '/guardian/programs':
      return _StaticFeatureConfig(
        title: '프로그램 참여 현황',
        subtitle: '당일 참여 상태와 만족도',
        accent: const Color(0xFF1B7A4B),
        stats: const <_StatData>[
          _StatData(label: '이번 주 참여율', value: '78%', tone: _StatTone.success),
          _StatData(label: '오늘 완료', value: '2/5', tone: _StatTone.info),
          _StatData(label: '불참', value: '1건', tone: _StatTone.warning),
        ],
        bullets: const <String>[
          '아침 명상/숲길 걷기 참여 완료',
          '치유 요가 1회 불참',
          '보호자 격려 메시지 템플릿 제공',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '코디네이터 문의', path: '/guardian/inquiry'),
        ],
      );
    case '/guardian/inquiry':
      return _StaticFeatureConfig(
        title: '코디네이터 문의',
        subtitle: '메시지 문의 / 통화 예약',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '문의 템플릿', value: '5개', tone: _StatTone.info),
          _StatData(label: '예약 슬롯', value: '6개', tone: _StatTone.success),
          _StatData(label: '응답 SLA', value: '24h', tone: _StatTone.warning),
        ],
        bullets: const <String>[
          '질문 템플릿 선택 후 바로 전송',
          '날짜/시간 선택으로 통화 예약',
          '동의 범위를 넘는 정보는 자동 차단',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '문의 보내기', path: '/guardian/inquiry'),
          _ActionData(label: '홈으로', path: '/guardian'),
        ],
      );
    case '/guardian/consent':
      return _StaticFeatureConfig(
        title: '공유 동의 상태',
        subtitle: '지표별 공개/비공개 권한',
        accent: const Color(0xFFEA580C),
        stats: const <_StatData>[
          _StatData(label: '허용 범위', value: '요약+7일', tone: _StatTone.warning),
          _StatData(label: '공유 지표', value: '3개', tone: _StatTone.success),
          _StatData(label: '비공개', value: '4개', tone: _StatTone.info),
        ],
        bullets: const <String>[
          '참가자 앱에서만 동의 범위 변경 가능',
          '보호자는 읽기 전용으로 확인',
          '비공개 항목은 제한 안내 문구 표시',
        ],
      );
    case '/guardian/settings':
      return _StaticFeatureConfig(
        title: '보호자 설정',
        subtitle: '알림 레벨 · 리포트 수신 · 역할 변경',
        accent: const Color(0xFFEA580C),
        stats: const <_StatData>[
          _StatData(label: '알림 조건', value: '주의 이상', tone: _StatTone.warning),
          _StatData(label: '리포트', value: '매주 월요일', tone: _StatTone.info),
          _StatData(label: '권한', value: '읽기 전용', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '동의 상태', path: '/guardian/consent'),
          _ActionData(label: '참가자 모드', path: '/'),
        ],
      );
    case '/guardian/access-expired':
      return _StaticFeatureConfig(
        title: '접근 기간 종료',
        subtitle: '기간 종료 후 요약 정보만 접근 가능',
        accent: const Color(0xFFEA580C),
        stats: const <_StatData>[
          _StatData(label: '기간', value: '03.10~03.17', tone: _StatTone.warning),
          _StatData(label: '상세 데이터', value: '제한', tone: _StatTone.info),
          _StatData(label: '요약 리포트', value: '허용', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '보호자 홈', path: '/guardian'),
          _ActionData(label: '다음 캠프 찾기', path: '/explore'),
        ],
      );

    case '/coord/camp-select':
      return _StaticFeatureConfig(
        title: '캠프 선택',
        subtitle: '운영할 캠프 전환',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '진행중', value: '1개', tone: _StatTone.success),
          _StatData(label: '예정', value: '1개', tone: _StatTone.info),
          _StatData(label: '완료', value: '1개', tone: _StatTone.warning),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '캠프보드 진입', path: '/coord'),
        ],
      );
    case '/coord/sessions':
      return _StaticFeatureConfig(
        title: '세션 진행',
        subtitle: '타임라인 · 체크인 · 메모',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '오늘 세션', value: '6개', tone: _StatTone.info),
          _StatData(label: '진행중', value: '1개', tone: _StatTone.success),
          _StatData(label: '대기', value: '4개', tone: _StatTone.warning),
        ],
        bullets: const <String>[
          '세션별 시작/일시중지/종료 제어',
          '참가자 출석 체크(출석/불참)',
          '세션 특이사항 태그 및 메모 저장',
        ],
        actions: const <_ActionData>[
          _ActionData(label: '참가자 상세', path: '/coord/participant-detail'),
        ],
      );
    case '/coord/check-report':
      return _StaticFeatureConfig(
        title: '체크리포트',
        subtitle: '오전/저녁/일일요약 작성',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '오전', value: '초안', tone: _StatTone.warning),
          _StatData(label: '저녁', value: '대기', tone: _StatTone.info),
          _StatData(label: '일일요약', value: '대기', tone: _StatTone.warning),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '관리자 제출', path: '/coord/check-report'),
          _ActionData(label: '캠프보드', path: '/coord'),
        ],
      );
    case '/coord/participants':
      return _StaticFeatureConfig(
        title: '참가자 운영 리스트',
        subtitle: '위험 우선 정렬 + 그룹 필터',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '관리필요', value: '1명', tone: _StatTone.danger),
          _StatData(label: '주의', value: '3명', tone: _StatTone.warning),
          _StatData(label: '정상', value: '4명', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '참가자 상세', path: '/coord/participant-detail'),
        ],
      );
    case '/coord/participant-detail':
    case '/coord/record':
      return _StaticFeatureConfig(
        title: '참가자 상세 케이스 파일',
        subtitle: '14일 추이 + 현장기록 + 조치 계획',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '수면', value: '55', tone: _StatTone.danger),
          _StatData(label: '스트레스', value: '52', tone: _StatTone.warning),
          _StatData(label: '리듬', value: '64', tone: _StatTone.info),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '체크리포트 입력', path: '/coord/check-report'),
          _ActionData(label: '에스컬레이션', path: '/coord/escalate'),
        ],
      );
    case '/coord/issues':
    case '/coord/issues/create':
    case '/coord/escalate':
    case '/coord/guardian-inquiries':
      return _StaticFeatureConfig(
        title: '이슈 · 문의 관리',
        subtitle: '티켓 등록/답변/공지 전파',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '미처리 이슈', value: '3건', tone: _StatTone.danger),
          _StatData(label: '문의 대기', value: '1건', tone: _StatTone.warning),
          _StatData(label: '공지 발송', value: '2건', tone: _StatTone.info),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '알림 센터', path: '/coord/alerts'),
          _ActionData(label: '캠프보드', path: '/coord'),
        ],
      );
    case '/coord/alerts':
      return _StaticFeatureConfig(
        title: '알림 센터',
        subtitle: '이상 패턴 감지 알림',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '미확인', value: '2건', tone: _StatTone.danger),
          _StatData(label: '진행중', value: '1건', tone: _StatTone.warning),
          _StatData(label: '완료', value: '1건', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '참가자 리스트', path: '/coord/participants'),
        ],
      );
    case '/coord/settings':
      return _StaticFeatureConfig(
        title: '코디네이터 설정',
        subtitle: '권한/보안/운영 매뉴얼',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '역할', value: '코디네이터', tone: _StatTone.info),
          _StatData(label: '담당', value: 'A조/B조', tone: _StatTone.success),
          _StatData(label: '권한', value: '케이스+보고', tone: _StatTone.warning),
        ],
        actions: const <_ActionData>[_ActionData(label: '참가자 모드', path: '/')],
      );

    case '/admin/participants':
      return _StaticFeatureConfig(
        title: '참가자 전체 현황',
        subtitle: '그룹/상태 필터 + 검색',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '관리필요', value: '1명', tone: _StatTone.danger),
          _StatData(label: '주의', value: '3명', tone: _StatTone.warning),
          _StatData(label: '정상', value: '4명', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '체크리포트 검토', path: '/admin/check-review'),
        ],
      );
    case '/admin/programs':
      return _StaticFeatureConfig(
        title: '프로그램 관리',
        subtitle: '캘린더/리스트 전환',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '월간 세션', value: '98건', tone: _StatTone.info),
          _StatData(label: '활성 프로그램', value: '8개', tone: _StatTone.success),
          _StatData(label: '비활성', value: '1개', tone: _StatTone.warning),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '오늘 세션 상세', path: '/admin/programs/detail'),
        ],
      );
    case '/admin/programs/detail':
      return _StaticFeatureConfig(
        title: '프로그램 일정 상세',
        subtitle: '세션 등록/수정/삭제',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '등록 세션', value: '3건', tone: _StatTone.info),
          _StatData(label: '정원 초과', value: '0건', tone: _StatTone.success),
          _StatData(label: '대기', value: '1건', tone: _StatTone.warning),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '프로그램 관리', path: '/admin/programs'),
        ],
      );
    case '/admin/menu':
      return _StaticFeatureConfig(
        title: '식단 관리',
        subtitle: '월간 캘린더 기반 등록 상태',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '등록 끼니', value: '78', tone: _StatTone.info),
          _StatData(label: '변경 공지', value: '2건', tone: _StatTone.warning),
          _StatData(label: '알레르기', value: '3건', tone: _StatTone.danger),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '오늘 식단 상세', path: '/admin/menu/detail'),
        ],
      );
    case '/admin/menu/detail':
      return _StaticFeatureConfig(
        title: '식단 상세',
        subtitle: '끼니별 메뉴/알레르기/영양 태그',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '아침', value: '1건', tone: _StatTone.warning),
          _StatData(label: '점심', value: '1건', tone: _StatTone.info),
          _StatData(label: '저녁', value: '1건', tone: _StatTone.success),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '식단 캘린더', path: '/admin/menu'),
        ],
      );
    case '/admin/rooms':
      return _StaticFeatureConfig(
        title: '숙소 관리',
        subtitle: '점유 그리드 + 배정 상세',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '점유율', value: '8/17', tone: _StatTone.info),
          _StatData(label: '빈 방', value: '2실', tone: _StatTone.success),
          _StatData(label: '만실', value: '1실', tone: _StatTone.warning),
        ],
      );
    case '/admin/more':
      return _StaticFeatureConfig(
        title: '더보기',
        subtitle: '공지/문의/댓글/권한/리포트/설정',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '문의 대기', value: '1건', tone: _StatTone.warning),
          _StatData(label: '신고 댓글', value: '1건', tone: _StatTone.danger),
          _StatData(label: '공지 예약', value: '1건', tone: _StatTone.info),
        ],
        actions: const <_ActionData>[
          _ActionData(label: '예약·결제', path: '/admin/bookings'),
          _ActionData(label: '데이터 통계', path: '/admin/data-stats'),
          _ActionData(label: '체크리포트 검토', path: '/admin/check-review'),
        ],
      );
    case '/admin/bookings':
      return _StaticFeatureConfig(
        title: '예약 · 결제 관리',
        subtitle: '결제 상태/매출/자동참여 생성',
        accent: const Color(0xFF059669),
        stats: const <_StatData>[
          _StatData(label: '총 예약', value: '7건', tone: _StatTone.info),
          _StatData(label: '결제 완료', value: '5건', tone: _StatTone.success),
          _StatData(label: '결제 대기', value: '1건', tone: _StatTone.warning),
        ],
      );
    case '/admin/data-stats':
      return _StaticFeatureConfig(
        title: '데이터 수집 통계',
        subtitle: '항목별 수집률/누락자 관리',
        accent: const Color(0xFFDC2626),
        stats: const <_StatData>[
          _StatData(label: '오늘 수집률', value: '83%', tone: _StatTone.success),
          _StatData(label: '누락자', value: '4명', tone: _StatTone.danger),
          _StatData(label: '참가자', value: '32명', tone: _StatTone.info),
        ],
      );
    case '/admin/check-review':
      return _StaticFeatureConfig(
        title: '체크리포트 검토',
        subtitle: '제출/반려/완료 폐루프 관리',
        accent: const Color(0xFF0EA5E9),
        stats: const <_StatData>[
          _StatData(label: '대기', value: '2건', tone: _StatTone.warning),
          _StatData(label: '반려', value: '1건', tone: _StatTone.danger),
          _StatData(label: '완료', value: '3건', tone: _StatTone.success),
        ],
      );
    case '/admin/analytics':
      return _StaticFeatureConfig(
        title: '운영 대시보드',
        subtitle: '캠프 전체 KPI',
        accent: const Color(0xFF7C3AED),
        stats: const <_StatData>[
          _StatData(label: '참가자', value: '32명', tone: _StatTone.info),
          _StatData(label: '측정 완료율', value: '91%', tone: _StatTone.success),
          _StatData(label: '주의/관리필요', value: '8명', tone: _StatTone.warning),
        ],
      );
    default:
      return null;
  }
}

class RoleSelectUpgradeScreen extends StatelessWidget {
  const RoleSelectUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final List<_RoleCardData> roles = <_RoleCardData>[
      _RoleCardData(
        label: '참가자',
        description: '내 건강 상태 점검과 맞춤 루틴',
        icon: 'User',
        color: const Color(0xFF1B7A4B),
        background: const Color(0xFFE8F5EE),
        onTap: () {
          appState.setMode(UserMode.participant);
          Navigator.pushNamed(context, '/');
        },
      ),
      _RoleCardData(
        label: '마을 참가 모드',
        description: '현재 참여 중인 치유마을에 입장',
        icon: 'TreePine',
        color: const Color(0xFF059669),
        background: const Color(0xFFD1FAE5),
        onTap: () => Navigator.pushNamed(context, '/village'),
      ),
      _RoleCardData(
        label: '보호자',
        description: '가족 상태 변화와 리포트 확인',
        icon: 'Heart',
        color: const Color(0xFFEA580C),
        background: const Color(0xFFFFF1E8),
        onTap: () {
          appState.setMode(UserMode.guardian);
          Navigator.pushNamed(context, '/guardian');
        },
      ),
      _RoleCardData(
        label: '코디네이터',
        description: '현장 운영과 케이스 관리',
        icon: 'ClipboardList',
        color: const Color(0xFF0EA5E9),
        background: const Color(0xFFE0F2FE),
        onTap: () {
          appState.setMode(UserMode.coordinator);
          Navigator.pushNamed(context, '/coord');
        },
      ),
      _RoleCardData(
        label: '관리자',
        description: '치유마을 운영 총괄',
        icon: 'Shield',
        color: const Color(0xFF7C3AED),
        background: const Color(0xFFF3E8FF),
        onTap: () {
          appState.setMode(UserMode.admin);
          Navigator.pushNamed(context, '/admin');
        },
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 56, 20, 20),
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              'CN',
              style: AppTypography.title16.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          Text('컨디션노트', style: AppTypography.h1),
          const SizedBox(height: 8),
          Text(
            '어떤 역할로 시작하시겠어요?',
            style: AppTypography.body14.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
          const SizedBox(height: 20),
          ...roles.map(
            (_RoleCardData role) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: role.onTap,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: AppShadows.card,
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: role.background,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: LucideIcon(
                          reactName: role.icon,
                          size: 20,
                          color: role.color,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(role.label, style: AppTypography.title16),
                            Text(
                              role.description,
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
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '역할은 설정에서 언제든 변경할 수 있습니다.\n의료 진단/처방 기능은 포함되어 있지 않습니다.',
            textAlign: TextAlign.center,
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }
}

class ExploreHomeUpgradeScreen extends StatefulWidget {
  const ExploreHomeUpgradeScreen({super.key});

  @override
  State<ExploreHomeUpgradeScreen> createState() =>
      _ExploreHomeUpgradeScreenState();
}

class _ExploreHomeUpgradeScreenState extends State<ExploreHomeUpgradeScreen> {
  String tab = 'village';
  String query = '';
  String purposeFilter = '전체';

  @override
  Widget build(BuildContext context) {
    final List<Program> filteredPrograms = programs
        .where((Program p) => p.status != 'completed')
        .where(
          (Program p) =>
              purposeFilter == '전체' || p.purpose.contains(purposeFilter),
        )
        .where(
          (Program p) =>
              query.isEmpty ||
              p.name.contains(query) ||
              (villageById(p.villageId)?.name ?? '').contains(query),
        )
        .toList(growable: false);
    final Set<String> villageIdsByProgram = filteredPrograms
        .map((Program p) => p.villageId)
        .toSet();
    final List<Village> filteredVillages = villages
        .where((Village v) {
          final bool queryMatch =
              query.isEmpty ||
              v.name.contains(query) ||
              v.region.contains(query);
          if (purposeFilter == '전체') {
            return queryMatch;
          }
          return queryMatch && villageIdsByProgram.contains(v.id);
        })
        .toList(growable: false);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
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
                    const LucideIcon(
                      reactName: 'Search',
                      size: 16,
                      color: Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        onChanged: (String v) => setState(() => query = v),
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
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children:
                    const <String>['전체', '수면', '리듬', '스트레스', '인지', '정서', '사회활동']
                        .map((String p) {
                          final bool selected = purposeFilter == p;
                          return InkWell(
                            onTap: () => setState(() => purposeFilter = p),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              height: 30,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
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
                                p,
                                style: AppTypography.body11.copyWith(
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                          );
                        })
                        .toList(growable: false),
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
                      child: _toggleTabButton(
                        selected: tab == 'village',
                        text: '추천 마을',
                        onTap: () => setState(() => tab = 'village'),
                      ),
                    ),
                    Expanded(
                      child: _toggleTabButton(
                        selected: tab == 'program',
                        text: '프로그램',
                        onTap: () => setState(() => tab = 'program'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (tab == 'village')
          ...filteredVillages.map((Village v) => _villageCard(context, v))
        else
          ...filteredPrograms.map((Program p) => _programCard(context, p)),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/camp'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('내 캠프 보기'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/explore/bookings'),
                  child: const Text('내 예약 · 결제'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _toggleTabButton({
    required bool selected,
    required String text,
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
          text,
          style: AppTypography.body12.copyWith(
            color: selected ? AppColors.foreground : AppColors.mutedForeground,
          ),
        ),
      ),
    );
  }

  Widget _villageCard(BuildContext context, Village village) {
    final List<Program> activePrograms = programs
        .where(
          (Program p) => p.villageId == village.id && p.status != 'completed',
        )
        .toList(growable: false);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/explore/village/${village.id}'),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.emphasis,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 76,
                decoration: BoxDecoration(
                  color: village.secondaryColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(village.logo, style: const TextStyle(fontSize: 38)),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(village.name, style: AppTypography.title16),
                        Row(
                          children: <Widget>[
                            const LucideIcon(
                              reactName: 'Star',
                              size: 12,
                              color: Color(0xFFF59E0B),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '4.8',
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFFF59E0B),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      village.region,
                      style: AppTypography.body11.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      village.description,
                      style: AppTypography.body12.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '진행중·예정 프로그램 ${activePrograms.length}개',
                      style: AppTypography.body11.copyWith(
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

  Widget _programCard(BuildContext context, Program program) {
    final Village village = villageById(program.villageId) ?? villages.first;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/explore/program/${program.id}'),
        borderRadius: BorderRadius.circular(14),
        child: Container(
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
                  Text(village.logo, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(program.name, style: AppTypography.title15),
                        Text(
                          village.name,
                          style: AppTypography.body11.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _statusChip(program.status),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  Text(
                    '${program.startDate.substring(5)} ~ ${program.endDate.substring(5)}',
                    style: AppTypography.body10.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₩${_price(program.price)}',
                    style: AppTypography.body10.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${program.enrolled}/${program.capacity}명',
                    style: AppTypography.body10.copyWith(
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
                    .map(
                      (String p) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: village.secondaryColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          p,
                          style: AppTypography.body10.copyWith(
                            color: village.primaryColor,
                          ),
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VillageDetailUpgradeScreen extends StatelessWidget {
  const VillageDetailUpgradeScreen({super.key, required this.villageId});

  final String villageId;

  @override
  Widget build(BuildContext context) {
    final Village? village = villageById(villageId);
    if (village == null) {
      return _notFound('마을 정보를 찾을 수 없습니다');
    }
    final List<Program> villagePrograms = programs
        .where(
          (Program p) => p.villageId == village.id && p.status != 'completed',
        )
        .toList(growable: false);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          height: 180,
          color: village.secondaryColor,
          alignment: Alignment.center,
          child: Text(village.logo, style: const TextStyle(fontSize: 72)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(village.name, style: AppTypography.h2),
                  Row(
                    children: <Widget>[
                      const LucideIcon(
                        reactName: 'Star',
                        size: 13,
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
                ],
              ),
              Text(
                village.region,
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${village.description}. 전문 코디네이터와 함께 수면·스트레스·생체리듬 개선 프로그램을 제공합니다.',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 12),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('시설 · 특징', style: AppTypography.title15),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children:
                          const <String>[
                                '자연 치유숲',
                                '명상실',
                                '다목적홀',
                                '쿠킹룸',
                                '정원 산책로',
                                '숙소 2인/4인실',
                              ]
                              .map(
                                (String s) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8F5EE),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    s,
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontFamily,
                                      fontSize: 11,
                                      color: Color(0xFF1B7A4B),
                                    ),
                                  ),
                                ),
                              )
                              .toList(growable: false),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text('운영 프로그램', style: AppTypography.title15),
              const SizedBox(height: 8),
              ...villagePrograms.map(
                (Program p) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/explore/program/${p.id}',
                    ),
                    child: _AppCard(
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  p.name,
                                  style: AppTypography.body13.copyWith(
                                    color: AppColors.foreground,
                                  ),
                                ),
                                Text(
                                  '${p.startDate.substring(5)} ~ ${p.endDate.substring(5)}  ·  ₩${_price(p.price)}',
                                  style: AppTypography.body11.copyWith(
                                    color: AppColors.mutedForeground,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _statusChip(p.status),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const LucideIcon(
                  reactName: 'Phone',
                  size: 14,
                  color: Color(0xFF374151),
                ),
                label: const Text('문의하기'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ProgramDetailUpgradeScreen extends StatelessWidget {
  const ProgramDetailUpgradeScreen({super.key, required this.programId});

  final String programId;

  @override
  Widget build(BuildContext context) {
    final Program? program = programById(programId);
    if (program == null) {
      return _notFound('프로그램 정보를 찾을 수 없습니다');
    }
    final Village village = villageById(program.villageId) ?? villages.first;
    final int days = _campDays(program);
    final int spotsLeft = program.capacity - program.enrolled;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          height: 160,
          color: village.secondaryColor,
          padding: const EdgeInsets.fromLTRB(16, 80, 16, 12),
          child: Row(
            children: <Widget>[
              Text(village.logo, style: const TextStyle(fontSize: 30)),
              const SizedBox(width: 8),
              Text(
                village.name,
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(program.name, style: AppTypography.h2),
              const SizedBox(height: 10),
              _AppCard(
                child: Column(
                  children: <Widget>[
                    _infoRow(
                      '기간',
                      '${program.startDate} ~ ${program.endDate} ($days일)',
                    ),
                    _infoRow('장소', village.region),
                    _infoRow(
                      '정원',
                      '${program.capacity}명 (잔여 ${spotsLeft.clamp(0, 99)}명)',
                    ),
                    _infoRow('참가비', '₩${_price(program.price)}'),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: program.purpose
                    .map(
                      (String p) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: village.secondaryColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          p,
                          style: AppTypography.body11.copyWith(
                            color: village.primaryColor,
                          ),
                        ),
                      ),
                    )
                    .toList(growable: false),
              ),
              const SizedBox(height: 10),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('포함 사항', style: AppTypography.body13),
                    const SizedBox(height: 6),
                    ...program.includes.map(
                      (String inc) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: <Widget>[
                            LucideIcon(
                              reactName: 'Check',
                              size: 13,
                              color: village.primaryColor,
                            ),
                            const SizedBox(width: 6),
                            Text(inc, style: AppTypography.body12),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8ED),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'AlertCircle',
                          size: 14,
                          color: Color(0xFFF59E0B),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '취소/환불 정책',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF92400E),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '시작 7일 전 전액 환불 · 3~6일 전 50% · 2일 이내 환불 불가',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF78716C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(
                    context,
                    '/explore/booking/${program.id}',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: village.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text('예약하기 · ₩${_price(program.price)}'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BookingUpgradeScreen extends StatefulWidget {
  const BookingUpgradeScreen({super.key, required this.programId});

  final String programId;

  @override
  State<BookingUpgradeScreen> createState() => _BookingUpgradeScreenState();
}

class _BookingUpgradeScreenState extends State<BookingUpgradeScreen> {
  String step = 'confirm';
  String payment = 'card';

  @override
  Widget build(BuildContext context) {
    final Program? program = programById(widget.programId);
    if (program == null) return _notFound('예약 정보를 찾을 수 없습니다');
    final Village village = villageById(program.villageId) ?? villages.first;

    if (step == 'complete') {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  color: village.secondaryColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: LucideIcon(
                  reactName: 'CheckCircle2',
                  size: 42,
                  color: village.primaryColor,
                ),
              ),
              const SizedBox(height: 14),
              Text('예약 완료', style: AppTypography.h1),
              Text(
                '${village.name} · ${program.name}',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  children: <Widget>[
                    _infoRow('프로그램', program.name),
                    _infoRow('기간', '${program.startDate} ~ ${program.endDate}'),
                    _infoRow('결제금액', '₩${_price(program.price)}'),
                    _infoRow('상태', '참여 확정'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, '/village/history'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: village.primaryColor,
                  ),
                  child: const Text('내 참여 일정 보기'),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/'),
                child: const Text('홈으로 돌아가기'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text(step == 'confirm' ? '예약 확인' : '결제', style: AppTypography.h2),
        const SizedBox(height: 10),
        Row(
          children: <Widget>[
            _stepChip('예약확인', step == 'confirm' || step == 'payment'),
            const SizedBox(width: 6),
            _stepChip('결제', step == 'payment'),
            const SizedBox(width: 6),
            _stepChip('완료', false),
          ],
        ),
        const SizedBox(height: 12),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(village.logo, style: const TextStyle(fontSize: 28)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(program.name, style: AppTypography.title16),
                        Text(
                          village.name,
                          style: AppTypography.body11.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _infoRow('기간', '${program.startDate} ~ ${program.endDate}'),
              _infoRow('포함', program.includes.join(' · ')),
              _infoRow('목적', program.purpose.join(' · ')),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (step == 'payment')
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('결제 수단', style: AppTypography.body13),
                const SizedBox(height: 8),
                ...<Map<String, String>>[
                  <String, String>{'id': 'card', 'label': '신용/체크카드'},
                  <String, String>{'id': 'transfer', 'label': '계좌이체'},
                  <String, String>{'id': 'kakao', 'label': '카카오페이'},
                ].map(
                  (Map<String, String> m) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: InkWell(
                      onTap: () => setState(() => payment = m['id']!),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: payment == m['id']
                              ? village.secondaryColor
                              : AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: payment == m['id']
                                ? village.primaryColor
                                : AppColors.border,
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            LucideIcon(
                              reactName: 'CreditCard',
                              size: 16,
                              color: payment == m['id']
                                  ? village.primaryColor
                                  : const Color(0xFF9CA3AF),
                            ),
                            const SizedBox(width: 8),
                            Text(m['label']!, style: AppTypography.body12),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                if (step == 'confirm') {
                  step = 'payment';
                } else {
                  step = 'complete';
                }
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: village.primaryColor,
            ),
            child: Text(
              step == 'confirm' ? '결제 진행' : '₩${_price(program.price)} 결제하기',
            ),
          ),
        ),
      ],
    );
  }

  Widget _stepChip(String label, bool active) {
    return Expanded(
      child: Container(
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.border,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: AppTypography.body10.copyWith(
            color: active ? Colors.white : AppColors.mutedForeground,
          ),
        ),
      ),
    );
  }
}

class MyBookingsUpgradeScreen extends StatefulWidget {
  const MyBookingsUpgradeScreen({super.key});

  @override
  State<MyBookingsUpgradeScreen> createState() =>
      _MyBookingsUpgradeScreenState();
}

class _MyBookingsUpgradeScreenState extends State<MyBookingsUpgradeScreen> {
  String tab = '전체';

  @override
  Widget build(BuildContext context) {
    final VillageStore store = VillageStore(AppStateScope.of(context));
    final List<Participation> rows = participations;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        Text('내 예약 · 결제', style: AppTypography.h2),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: const <String>['전체', '결제완료', '진행중', '완료', '취소']
              .map((String t) => ChoiceChip(label: Text(t), selected: false))
              .toList(growable: false),
        ),
        const SizedBox(height: 10),
        ...rows.map((Participation p) {
          final Village village =
              store.getVillage(p.villageId) ?? villages.first;
          final Program program =
              store.getProgram(p.programId) ?? programs.first;
          final String status = p.status;
          if (tab != '전체') {
            if (tab == '진행중' && status != 'active') {
              return const SizedBox.shrink();
            }
            if (tab == '완료' && status != 'completed') {
              return const SizedBox.shrink();
            }
            if (tab == '결제완료' && p.reservationStatus != 'paid') {
              return const SizedBox.shrink();
            }
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Column(
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(village.logo, style: const TextStyle(fontSize: 22)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(program.name, style: AppTypography.body13),
                            Text(
                              village.name,
                              style: AppTypography.body11.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _statusChip(status),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        '${p.startDate} ~ ${p.endDate}',
                        style: AppTypography.body10.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                      Text(
                        '₩${_price(program.price)}',
                        style: AppTypography.body10.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class ParticipationSelectUpgradeScreen extends StatelessWidget {
  const ParticipationSelectUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final VillageStore store = VillageStore(appState);

    final List<Participation> active = store.getActiveParticipations();
    final List<Participation> upcoming = store.getUpcomingParticipations();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 36, 20, 20),
      children: <Widget>[
        Text('참여 공간 선택', style: AppTypography.h1),
        Text(
          '입장할 치유마을을 선택하세요',
          style: AppTypography.body13.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '진행중인 참여',
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        ...active.map((Participation p) {
          final Village village =
              store.getVillage(p.villageId) ?? villages.first;
          final Program program =
              store.getProgram(p.programId) ?? programs.first;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () {
                store.enterVillage(p.id);
                Navigator.pushNamed(context, '/village/entrance');
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: AppShadows.emphasis,
                  border: Border(
                    left: BorderSide(color: village.primaryColor, width: 3),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text(
                          village.logo,
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(village.name, style: AppTypography.title16),
                              Text(
                                program.name,
                                style: AppTypography.body12.copyWith(
                                  color: AppColors.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: village.primaryColor,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'D-${store.getDaysRemaining()}',
                            style: AppTypography.body10.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Text(
          '예정된 참여',
          style: AppTypography.body12.copyWith(
            color: AppColors.mutedForeground,
          ),
        ),
        const SizedBox(height: 8),
        ...upcoming.map((Participation p) {
          final Village village =
              store.getVillage(p.villageId) ?? villages.first;
          final Program program =
              store.getProgram(p.programId) ?? programs.first;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Row(
                children: <Widget>[
                  Text(village.logo, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(village.name, style: AppTypography.body13),
                        Text(
                          '${program.name} · 대기중',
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
          );
        }),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => Navigator.pushNamed(context, '/village/history'),
          icon: const LucideIcon(
            reactName: 'Calendar',
            size: 14,
            color: Color(0xFF6B7280),
          ),
          label: const Text('예정 / 과거 참여 일정 보기'),
        ),
      ],
    );
  }
}

class VillageEntranceUpgradeScreen extends StatefulWidget {
  const VillageEntranceUpgradeScreen({super.key});

  @override
  State<VillageEntranceUpgradeScreen> createState() =>
      _VillageEntranceUpgradeScreenState();
}

class _VillageEntranceUpgradeScreenState
    extends State<VillageEntranceUpgradeScreen> {
  String phase = 'enter';
  Timer? t1;
  Timer? t2;
  Timer? t3;

  @override
  void initState() {
    super.initState();
    t1 = Timer(
      const Duration(milliseconds: 800),
      () => setState(() => phase = 'welcome'),
    );
    t2 = Timer(
      const Duration(milliseconds: 2200),
      () => setState(() => phase = 'done'),
    );
    t3 = Timer(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      Navigator.pushNamed(context, '/village');
    });
  }

  @override
  void dispose() {
    t1?.cancel();
    t2?.cancel();
    t3?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final VillageStore store = VillageStore(AppStateScope.of(context));
    final Village village = store.activeVillage ?? villages.first;
    final Program program = store.activeProgram ?? programs.first;

    return Container(
      color: phase == 'enter' ? AppColors.background : village.secondaryColor,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(village.logo, style: const TextStyle(fontSize: 64)),
            const SizedBox(height: 12),
            Text(village.name, style: AppTypography.h1),
            Text(
              '${program.name}에 오신 것을 환영합니다',
              style: AppTypography.body13.copyWith(
                color: AppColors.mutedForeground,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.82),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: <Widget>[
                  Text('오늘의 일정이 준비되어 있어요', style: AppTypography.body12),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: village.primaryColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '남은 일정 D-${store.getDaysRemaining()}',
                      style: AppTypography.body11.copyWith(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (phase == 'done')
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List<Widget>.generate(
                  3,
                  (int i) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: village.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ParticipationHistoryUpgradeScreen extends StatelessWidget {
  const ParticipationHistoryUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final VillageStore store = VillageStore(AppStateScope.of(context));
    final List<Participation> sorted = List<Participation>.from(participations)
      ..sort(
        (Participation a, Participation b) =>
            b.startDate.compareTo(a.startDate),
      );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Text('내 참여 이력', style: AppTypography.h2),
        const SizedBox(height: 10),
        ...sorted.map((Participation p) {
          final Village village =
              store.getVillage(p.villageId) ?? villages.first;
          final Program program =
              store.getProgram(p.programId) ?? programs.first;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InkWell(
              onTap: p.status == 'active'
                  ? () {
                      store.enterVillage(p.id);
                      Navigator.pushNamed(context, '/village');
                    }
                  : null,
              child: _AppCard(
                child: Row(
                  children: <Widget>[
                    Text(village.logo, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(village.name, style: AppTypography.body13),
                          Text(
                            program.name,
                            style: AppTypography.body11.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                          Text(
                            '${p.startDate} ~ ${p.endDate}',
                            style: AppTypography.body10.copyWith(
                              color: AppColors.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _statusChip(p.status),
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

class VillageDashboardUpgradeScreen extends StatelessWidget {
  const VillageDashboardUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final VillageStore store = VillageStore(AppStateScope.of(context));
    final Village village = store.activeVillage ?? villages.first;
    final Program program = store.activeProgram ?? programs.first;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border(
              top: BorderSide(color: village.primaryColor, width: 3),
            ),
            boxShadow: AppShadows.emphasis,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(village.logo, style: const TextStyle(fontSize: 32)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('안녕하세요, 김영숙님', style: AppTypography.title16),
                        Text(
                          '${village.name}에서의 하루를 시작해보세요',
                          style: AppTypography.body12.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: store.getProgressPercent() / 100,
                color: village.primaryColor,
                backgroundColor: AppColors.muted,
                borderRadius: BorderRadius.circular(999),
              ),
              const SizedBox(height: 4),
              Text(
                '${program.name} · 진행률 ${store.getProgressPercent()}%',
                style: AppTypography.body11.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text('오늘 일정', style: AppTypography.title15),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/village/schedule'),
                    child: const Text('전체 일정'),
                  ),
                ],
              ),
              ...<Map<String, String>>[
                <String, String>{
                  'time': '07:30',
                  'name': '아침 명상',
                  'place': '명상실',
                  'status': '완료',
                },
                <String, String>{
                  'time': '09:00',
                  'name': '숲길 걷기',
                  'place': '치유숲',
                  'status': '진행중',
                },
                <String, String>{
                  'time': '14:00',
                  'name': '자연식 요리',
                  'place': '쿠킹홀',
                  'status': '예정',
                },
              ].map(
                (Map<String, String> item) => Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: item['status'] == '진행중'
                        ? village.secondaryColor
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 44,
                        child: Text(item['time']!, style: AppTypography.body12),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(item['name']!, style: AppTypography.body12),
                            Text(
                              item['place']!,
                              style: AppTypography.body10.copyWith(
                                color: AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _statusChip(
                        item['status'] == '진행중'
                            ? 'active'
                            : item['status'] == '완료'
                            ? 'completed'
                            : 'upcoming',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 4,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children:
              <_QuickRoute>[
                    _QuickRoute(
                      '식단',
                      'Utensils',
                      '/village/meal',
                      const Color(0xFFF59E0B),
                    ),
                    _QuickRoute(
                      '숙소',
                      'Building2',
                      '/village/room',
                      const Color(0xFF7C3AED),
                    ),
                    _QuickRoute(
                      '공지',
                      'Bell',
                      '/village/notices',
                      const Color(0xFF0EA5E9),
                    ),
                    _QuickRoute(
                      '문의',
                      'MessageSquare',
                      '/village/inquiry',
                      const Color(0xFFEC4899),
                    ),
                  ]
                  .map((_QuickRoute q) {
                    return InkWell(
                      onTap: () => Navigator.pushNamed(context, q.path),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: AppShadows.card,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: q.color.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: LucideIcon(
                                reactName: q.icon,
                                size: 16,
                                color: q.color,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.label,
                              style: AppTypography.body10.copyWith(
                                color: AppColors.foreground,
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
    );
  }
}

class VillageScheduleUpgradeScreen extends StatefulWidget {
  const VillageScheduleUpgradeScreen({super.key});

  @override
  State<VillageScheduleUpgradeScreen> createState() =>
      _VillageScheduleUpgradeScreenState();
}

class _VillageScheduleUpgradeScreenState
    extends State<VillageScheduleUpgradeScreen> {
  String day = '월';

  @override
  Widget build(BuildContext context) {
    final Village village =
        VillageStore(AppStateScope.of(context)).activeVillage ?? villages.first;
    final Map<String, List<Map<String, String>>> schedule =
        <String, List<Map<String, String>>>{
          '월': <Map<String, String>>[
            <String, String>{
              'time': '07:30',
              'name': '아침 명상',
              'place': '명상실',
              'duration': '30분',
            },
            <String, String>{
              'time': '09:00',
              'name': '숲길 걷기',
              'place': '치유숲',
              'duration': '60분',
            },
            <String, String>{
              'time': '14:00',
              'name': '자연식 요리',
              'place': '쿠킹홀',
              'duration': '90분',
            },
          ],
          '화': <Map<String, String>>[
            <String, String>{
              'time': '11:00',
              'name': '치유 요가',
              'place': '다목적실',
              'duration': '50분',
            },
            <String, String>{
              'time': '16:00',
              'name': '숲속 대화',
              'place': '쉼터',
              'duration': '60분',
            },
          ],
          '수': <Map<String, String>>[
            <String, String>{
              'time': '14:00',
              'name': '두뇌 활동',
              'place': '교육실',
              'duration': '40분',
            },
          ],
          '목': <Map<String, String>>[
            <String, String>{
              'time': '14:00',
              'name': '원예 치유',
              'place': '정원',
              'duration': '60분',
            },
          ],
          '금': <Map<String, String>>[
            <String, String>{
              'time': '09:00',
              'name': '숲길 걷기',
              'place': '치유숲',
              'duration': '60분',
            },
          ],
          '토': <Map<String, String>>[
            <String, String>{
              'time': '09:00',
              'name': '자유 산책',
              'place': '마을 주변',
              'duration': '자유',
            },
          ],
          '일': <Map<String, String>>[],
        };

    final List<Map<String, String>> items =
        schedule[day] ?? <Map<String, String>>[];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '프로그램 일정', fallbackPath: '/camp'),
        const SizedBox(height: 12),
        Row(
          children: const <String>['월', '화', '수', '목', '금', '토', '일']
              .map((String d) => Expanded(child: SizedBox.shrink()))
              .toList(growable: false),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: const <String>['월', '화', '수', '목', '금', '토', '일']
              .map((String d) => SizedBox(width: 42, child: Text('')))
              .toList(growable: false),
        ),
        const SizedBox(height: 4),
        Row(
          children: const <String>['월', '화', '수', '목', '금', '토', '일']
              .map((String d) => Expanded(child: SizedBox.shrink()))
              .toList(growable: false),
        ),
        const SizedBox(height: 2),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: const <String>['월', '화', '수', '목', '금', '토', '일']
              .map((String d) => InkWell(child: SizedBox.shrink()))
              .toList(growable: false),
        ),
        const SizedBox(height: 2),
        Row(
          children: const <String>['월', '화', '수', '목', '금', '토', '일']
              .map((String d) => Expanded(child: SizedBox.shrink()))
              .toList(growable: false),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: <String>['월', '화', '수', '목', '금', '토', '일']
              .map(
                (String d) => InkWell(
                  onTap: () => setState(() => day = d),
                  child: Container(
                    width: 42,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: day == d ? village.primaryColor : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: day == d
                            ? village.primaryColor
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      d,
                      style: AppTypography.body11.copyWith(
                        color: day == d
                            ? Colors.white
                            : AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ),
              )
              .toList(growable: false),
        ),
        const SizedBox(height: 10),
        if (items.isEmpty)
          _AppCard(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  '자유 일정입니다',
                  style: AppTypography.body13.copyWith(
                    color: AppColors.mutedForeground,
                  ),
                ),
              ),
            ),
          )
        else
          ...items.map(
            (Map<String, String> i) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _AppCard(
                child: Row(
                  children: <Widget>[
                    SizedBox(
                      width: 48,
                      child: Text(i['time']!, style: AppTypography.body13),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(i['name']!, style: AppTypography.body13),
                          Text(
                            '${i['place']} · ${i['duration']}',
                            style: AppTypography.body10.copyWith(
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
          ),
      ],
    );
  }
}

class VillageMealUpgradeScreen extends StatefulWidget {
  const VillageMealUpgradeScreen({super.key});

  @override
  State<VillageMealUpgradeScreen> createState() =>
      _VillageMealUpgradeScreenState();
}

class _VillageMealUpgradeScreenState extends State<VillageMealUpgradeScreen> {
  String day = '월';

  @override
  Widget build(BuildContext context) {
    final Village village =
        VillageStore(AppStateScope.of(context)).activeVillage ?? villages.first;
    final Map<String, List<Map<String, Object>>> meals =
        <String, List<Map<String, Object>>>{
          '월': <Map<String, Object>>[
            <String, Object>{
              'meal': '아침',
              'name': '현미밥 · 된장국 · 나물 3종',
              'allergens': <String>['대두'],
            },
            <String, Object>{
              'meal': '점심',
              'name': '닭가슴살 샐러드 · 잡곡밥',
              'allergens': <String>[],
            },
            <String, Object>{
              'meal': '저녁',
              'name': '생선구이 · 미역국 · 계절 과일',
              'allergens': <String>['생선'],
            },
          ],
          '화': <Map<String, Object>>[
            <String, Object>{
              'meal': '아침',
              'name': '오트밀 · 과일 요거트',
              'allergens': <String>['유제품'],
            },
            <String, Object>{
              'meal': '점심',
              'name': '비빔밥 · 두부탕',
              'allergens': <String>['대두', '계란'],
            },
          ],
          '수': <Map<String, Object>>[],
          '목': <Map<String, Object>>[],
          '금': <Map<String, Object>>[],
          '토': <Map<String, Object>>[],
          '일': <Map<String, Object>>[],
        };

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '이번 주 식단', fallbackPath: '/camp'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8ED),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '3/3(월) 저녁 메뉴가 생선구이로 변경되었습니다',
            style: AppTypography.body11.copyWith(
              color: const Color(0xFF92400E),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: <String>['월', '화', '수', '목', '금', '토', '일']
              .map(
                (String d) => InkWell(
                  onTap: () => setState(() => day = d),
                  child: Container(
                    width: 42,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: day == d ? village.primaryColor : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: day == d
                            ? village.primaryColor
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      d,
                      style: AppTypography.body11.copyWith(
                        color: day == d
                            ? Colors.white
                            : AppColors.mutedForeground,
                      ),
                    ),
                  ),
                ),
              )
              .toList(growable: false),
        ),
        const SizedBox(height: 10),
        ...(meals[day] ?? const <Map<String, Object>>[]).map((
          Map<String, Object> m,
        ) {
          final List<String> allergens =
              (m['allergens'] as List<String>?) ?? const <String>[];
          final String meal = m['meal']! as String;
          final Color color = meal == '아침'
              ? const Color(0xFFF59E0B)
              : meal == '점심'
              ? const Color(0xFF0EA5E9)
              : const Color(0xFF7C3AED);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Row(
                children: <Widget>[
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      meal,
                      style: AppTypography.body10.copyWith(color: color),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(m['name']! as String, style: AppTypography.body12),
                        if (allergens.isNotEmpty)
                          Text(
                            '알레르기: ${allergens.join(', ')}',
                            style: AppTypography.body10.copyWith(
                              color: const Color(0xFFDC2626),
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
      ],
    );
  }
}

class VillageRoomUpgradeScreen extends StatelessWidget {
  const VillageRoomUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '숙소 정보', fallbackPath: '/camp'),
        const SizedBox(height: 12),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('A동 2층 203호', style: AppTypography.title16),
              Text(
                '2인실 · 화장실 포함',
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 8),
              _infoRow('입실', '2026.03.10 15:00'),
              _infoRow('퇴실', '2026.03.17 11:00'),
              _infoRow('동반 배정', '박순자님'),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('이용 안내', style: AppTypography.title15),
              const SizedBox(height: 6),
              ...const <String>[
                '실내 흡연 금지',
                '22:00 이후 정숙',
                '객실 내 음식물 반입 자제',
                '퇴실 시 키 반납',
              ].map(
                (String s) => Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Text(
                    '· $s',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF374151),
                    ),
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
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const LucideIcon(
                  reactName: 'Phone',
                  size: 14,
                  color: Color(0xFF374151),
                ),
                label: const Text('코디 연락'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, '/village/inquiry'),
                icon: const LucideIcon(
                  reactName: 'MessageSquare',
                  size: 14,
                  color: Color(0xFF374151),
                ),
                label: const Text('문의하기'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class VillageNoticesUpgradeScreen extends StatelessWidget {
  const VillageNoticesUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> notices = <Map<String, Object>>[
      <String, Object>{
        'title': '3월 캠프 오리엔테이션 안내',
        'date': '03.10',
        'pinned': true,
        'count': 3,
      },
      <String, Object>{
        'title': '저녁 메뉴 변경 안내',
        'date': '03.02',
        'pinned': false,
        'count': 1,
      },
      <String, Object>{
        'title': '숲길 걷기 준비물 안내',
        'date': '03.01',
        'pinned': false,
        'count': 0,
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '공지사항', fallbackPath: '/camp'),
        const SizedBox(height: 12),
        ...notices.map(
          (Map<String, Object> notice) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      if ((notice['pinned'] as bool?) == true)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: LucideIcon(
                            reactName: 'Tag',
                            size: 12,
                            color: Color(0xFF7C3AED),
                          ),
                        ),
                      Expanded(
                        child: Text(
                          notice['title']! as String,
                          style: AppTypography.body13,
                        ),
                      ),
                      Text(
                        notice['date']! as String,
                        style: AppTypography.body10.copyWith(
                          color: AppColors.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '참가자 여러분 안녕하세요. 운영 변동 사항을 안내드립니다.',
                    style: AppTypography.body11.copyWith(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  if ((notice['count'] as int? ?? 0) > 0)
                    Text(
                      '댓글 ${(notice['count'] as int)}개',
                      style: AppTypography.body10.copyWith(
                        color: AppColors.mutedForeground,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class VillageInquiryUpgradeScreen extends StatefulWidget {
  const VillageInquiryUpgradeScreen({super.key});

  @override
  State<VillageInquiryUpgradeScreen> createState() =>
      _VillageInquiryUpgradeScreenState();
}

class _VillageInquiryUpgradeScreenState
    extends State<VillageInquiryUpgradeScreen> {
  bool showForm = false;
  String type = '건강';

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> inquiries = <Map<String, String>>[
      <String, String>{
        'type': '건강',
        'title': '측정기 데이터가 동기화되지 않습니다',
        'status': '대기',
      },
      <String, String>{
        'type': '일정',
        'title': '오후 프로그램 시간 확인 요청',
        'status': '답변완료',
      },
      <String, String>{'type': '숙소', 'title': '온수 관련 문의', 'status': '처리완료'},
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '문의/건의', fallbackPath: '/camp'),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            onPressed: () => setState(() => showForm = !showForm),
            icon: const LucideIcon(
              reactName: 'Plus',
              size: 16,
              color: Color(0xFF0EA5E9),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFF0F9FF),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '문의 내용은 담당 코디네이터와 관리자에게만 전달됩니다.',
            style: AppTypography.body10.copyWith(
              color: const Color(0xFF0369A1),
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (showForm)
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('새 문의 작성', style: AppTypography.title15),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: const <String>['건강', '일정', '숙소', '식단', '기타']
                      .map(
                        (String t) =>
                            ChoiceChip(label: Text(t), selected: false),
                      )
                      .toList(growable: false),
                ),
                const SizedBox(height: 8),
                TextField(
                  decoration: const InputDecoration(hintText: '제목'),
                  onChanged: (_) {},
                ),
                const SizedBox(height: 6),
                TextField(
                  maxLines: 3,
                  decoration: const InputDecoration(hintText: '문의 내용을 작성해주세요'),
                  onChanged: (_) {},
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => setState(() => showForm = false),
                    child: const Text('문의 등록'),
                  ),
                ),
              ],
            ),
          ),
        ...inquiries.map(
          (Map<String, String> inq) => Padding(
            padding: const EdgeInsets.only(top: 8),
            child: _AppCard(
              child: Row(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      inq['type']!,
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(inq['title']!, style: AppTypography.body12),
                  ),
                  _statusChip(inq['status'] == '대기' ? 'pending' : 'completed'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class VillageCompletionUpgradeScreen extends StatefulWidget {
  const VillageCompletionUpgradeScreen({super.key});

  @override
  State<VillageCompletionUpgradeScreen> createState() =>
      _VillageCompletionUpgradeScreenState();
}

class _VillageCompletionUpgradeScreenState
    extends State<VillageCompletionUpgradeScreen> {
  String phase = 'congrats';

  @override
  Widget build(BuildContext context) {
    final VillageStore store = VillageStore(AppStateScope.of(context));
    final Village village = store.activeVillage ?? villages.first;
    final Program program = store.activeProgram ?? programs.first;

    if (phase == 'congrats') {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: village.primaryColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const LucideIcon(
                  reactName: 'CheckCircle2',
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text('수고하셨습니다!', style: AppTypography.h1),
              Text(
                '${village.name} · ${program.name}',
                style: AppTypography.body13.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => setState(() => phase = 'report'),
                icon: const LucideIcon(
                  reactName: 'Sparkles',
                  size: 16,
                  color: Colors.white,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: village.primaryColor,
                ),
                label: const Text('변화 요약 보기'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      children: <Widget>[
        Center(child: Text(village.logo, style: const TextStyle(fontSize: 32))),
        const SizedBox(height: 6),
        Center(
          child: Text('${program.name} 변화 요약', style: AppTypography.title16),
        ),
        const SizedBox(height: 12),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('참여 기간 동안의 변화', style: AppTypography.title15),
              const SizedBox(height: 8),
              ...const <Map<String, String>>[
                <String, String>{
                  'label': '수면',
                  'before': '5.2시간',
                  'after': '6.8시간',
                  'change': '+1.6시간',
                },
                <String, String>{
                  'label': '스트레스',
                  'before': '높음',
                  'after': '낮음',
                  'change': '2단계 개선',
                },
                <String, String>{
                  'label': '자율신경',
                  'before': '불안정',
                  'after': '안정',
                  'change': '정상화',
                },
              ].map(
                (Map<String, String> row) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 56,
                        child: Text(
                          row['label']!,
                          style: AppTypography.body11.copyWith(
                            color: AppColors.mutedForeground,
                          ),
                        ),
                      ),
                      Text(
                        row['before']!,
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const LucideIcon(
                        reactName: 'ChevronRight',
                        size: 10,
                        color: Color(0xFFD1D5DB),
                      ),
                      const SizedBox(width: 4),
                      Text(row['after']!, style: AppTypography.body12),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: village.secondaryColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          row['change']!,
                          style: AppTypography.body10.copyWith(
                            color: village.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              store.exitVillage();
              Navigator.pushNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: village.primaryColor,
            ),
            child: const Text('일반 모드로 돌아가기'),
          ),
        ),
      ],
    );
  }
}

class GuardianHomeUpgradeScreen extends StatelessWidget {
  const GuardianHomeUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          color: const Color(0xFFFFF1E8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: <Widget>[
              const Text('🏔️', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '고라데이 치유마을 · 3월 치유캠프',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFFEA580C),
                      ),
                    ),
                    Text(
                      '접근 기간: 03.10~03.17 · D-15',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEA580C).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '기간 내 접근',
                  style: AppTypography.body10.copyWith(
                    color: const Color(0xFFEA580C),
                  ),
                ),
              ),
            ],
          ),
        ),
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
                  Row(
                    children: <Widget>[
                      _roleBadge('guardian'),
                      const SizedBox(width: 8),
                      Text(
                        '읽기 전용',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, '/guardian/alerts'),
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: 36,
                      height: 36,
                      child: Stack(
                        children: const <Widget>[
                          Center(
                            child: LucideIcon(
                              reactName: 'Bell',
                              size: 20,
                              color: Color(0xFF374151),
                            ),
                          ),
                          Positioned(top: 6, right: 6, child: _RedDot()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F5EE),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '김',
                      style: AppTypography.body14.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '김영숙님의 오늘',
                          style: AppTypography.title16.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: <Widget>[
                            Text(
                              '캠프 3일차',
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '·',
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const LucideIcon(
                              reactName: 'Clock',
                              size: 10,
                              color: Color(0xFF9CA3AF),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '2:30 PM 동기화',
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: <Widget>[
                    const LucideIcon(
                      reactName: 'Shield',
                      size: 12,
                      color: Color(0xFFEA580C),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '공유 범위: 요약 + 7일 추이',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFFEA580C),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '오늘 상태',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        _statusBadge('caution'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '수면 점수가 다소 낮고, 스트레스가 약간 높아요. 전반적으로 주의가 필요한 날이에요.',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF374151),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const <Widget>[
                        Expanded(
                          child: _GuardianMetricCard(
                            icon: 'Moon',
                            label: '수면',
                            value: '62',
                            color: Color(0xFFEA580C),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _GuardianMetricCard(
                            icon: 'Heart',
                            label: '스트레스',
                            value: '52',
                            color: Color(0xFFEA580C),
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: _GuardianMetricCard(
                            icon: 'Activity',
                            label: '활동',
                            value: '양호',
                            color: Color(0xFF1B7A4B),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '최근 7일 변화',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            const LucideIcon(
                              reactName: 'TrendingDown',
                              size: 14,
                              color: Color(0xFFEF4444),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '수면 하락',
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(
                      height: 80,
                      child: _MultiLineSparkChart(
                        lines: <_SparkLineSpec>[
                          _SparkLineSpec(
                            values: <double>[68, 72, 60, 65, 70, 75, 62],
                            color: Color(0xFF0EA5E9),
                            strokeWidth: 2,
                          ),
                          _SparkLineSpec(
                            values: <double>[42, 38, 55, 50, 45, 40, 52],
                            color: Color(0xFFF59E0B),
                            strokeWidth: 1.5,
                            dashed: true,
                          ),
                          _SparkLineSpec(
                            values: <double>[72, 75, 65, 68, 70, 76, 64],
                            color: Color(0xFF1B7A4B),
                            strokeWidth: 1.5,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const <Widget>[
                        _LegendDot('수면', Color(0xFF0EA5E9)),
                        _LegendDot('스트레스', Color(0xFFF59E0B)),
                        _LegendDot('리듬', Color(0xFF1B7A4B)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/guardian/trends'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const <Widget>[
                          Text('추이 상세 보기'),
                          SizedBox(width: 2),
                          LucideIcon(
                            reactName: 'ChevronRight',
                            size: 12,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '권장 액션',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1E8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              const LucideIcon(
                                reactName: 'Phone',
                                size: 14,
                                color: Color(0xFFEA580C),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '안부 전화 권장',
                                style: AppTypography.body13.copyWith(
                                  color: const Color(0xFF111827),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '수면 점수가 3일째 하락 중이에요. 편안한 안부 전화가 도움이 될 수 있어요.',
                            style: AppTypography.body11.copyWith(
                              color: const Color(0xFF6B7280),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const LucideIcon(
                                reactName: 'Phone',
                                size: 14,
                                color: Colors.white,
                              ),
                              label: const Text('안부 전화'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton.icon(
                              onPressed: () => Navigator.pushNamed(
                                context,
                                '/guardian/inquiry',
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF374151),
                                side: const BorderSide(
                                  color: Color(0xFFE5E7EB),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const LucideIcon(
                                reactName: 'MessageSquare',
                                size: 14,
                                color: Color(0xFF374151),
                              ),
                              label: const Text('코디네이터 문의'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '알림',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          '2개 미확인',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, Object>>[
                      <String, Object>{
                        'title': '수면 점수 3일 연속 하락',
                        'time': '2시간 전',
                        'status': 'danger',
                        'read': false,
                      },
                      <String, Object>{
                        'title': '스트레스 지수 일시 상승',
                        'time': '어제',
                        'status': 'caution',
                        'read': false,
                      },
                      <String, Object>{
                        'title': '오늘 프로그램 참여 완료',
                        'time': '오늘 오후',
                        'status': 'normal',
                        'read': true,
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, Object>> entry,
                    ) {
                      final bool read = entry.value['read']! as bool;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            _statusBadge(
                              entry.value['status']! as String,
                              small: true,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    entry.value['title']! as String,
                                    style: AppTypography.body12.copyWith(
                                      color: read
                                          ? const Color(0xFF9CA3AF)
                                          : const Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    entry.value['time']! as String,
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!read)
                              const Padding(
                                padding: EdgeInsets.only(top: 4),
                                child: _RedDot(),
                              ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/guardian/report'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF374151),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const LucideIcon(
                          reactName: 'FileText',
                          size: 14,
                          color: Color(0xFF374151),
                        ),
                        label: const Text('주간 리포트'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/guardian/programs'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF374151),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const LucideIcon(
                          reactName: 'Activity',
                          size: 14,
                          color: Color(0xFF374151),
                        ),
                        label: const Text('참여 현황'),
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
}

class _GuardianMetricCard extends StatelessWidget {
  const _GuardianMetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final String icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: <Widget>[
          LucideIcon(reactName: icon, size: 16, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTypography.body10.copyWith(
              color: const Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 1),
          Text(
            value,
            style: AppTypography.title16.copyWith(
              color: const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}

class _RedDot extends StatelessWidget {
  const _RedDot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFFEF4444),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _SparkLineSpec {
  const _SparkLineSpec({
    required this.values,
    required this.color,
    this.strokeWidth = 2,
    this.dashed = false,
  });

  final List<double> values;
  final Color color;
  final double strokeWidth;
  final bool dashed;
}

class _MultiLineSparkChart extends StatelessWidget {
  const _MultiLineSparkChart({required this.lines});

  final List<_SparkLineSpec> lines;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MultiLineSparkPainter(lines),
      size: Size.infinite,
    );
  }
}

class _MultiLineSparkPainter extends CustomPainter {
  const _MultiLineSparkPainter(this.lines);

  final List<_SparkLineSpec> lines;

  @override
  void paint(Canvas canvas, Size size) {
    if (lines.isEmpty) return;
    double minValue = double.infinity;
    double maxValue = double.negativeInfinity;
    for (final _SparkLineSpec line in lines) {
      for (final double value in line.values) {
        if (value < minValue) minValue = value;
        if (value > maxValue) maxValue = value;
      }
    }
    final double range = (maxValue - minValue).abs() < 0.0001
        ? 1
        : (maxValue - minValue);
    for (final _SparkLineSpec line in lines) {
      if (line.values.length < 2) continue;
      final Path path = Path();
      for (int i = 0; i < line.values.length; i += 1) {
        final double x = size.width * i / (line.values.length - 1);
        final double normalized = (line.values[i] - minValue) / range;
        final double y = size.height - (normalized * (size.height - 4)) - 2;
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      final Paint paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = line.strokeWidth
        ..color = line.color
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      if (!line.dashed) {
        canvas.drawPath(path, paint);
        continue;
      }
      const double dash = 5;
      const double gap = 4;
      for (final metric in path.computeMetrics()) {
        double distance = 0;
        while (distance < metric.length) {
          final double end = (distance + dash).clamp(0, metric.length);
          canvas.drawPath(metric.extractPath(distance, end), paint);
          distance += dash + gap;
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _MultiLineSparkPainter oldDelegate) =>
      oldDelegate.lines != lines;
}

class GuardianTrendsUpgradeScreen extends StatefulWidget {
  const GuardianTrendsUpgradeScreen({super.key});

  @override
  State<GuardianTrendsUpgradeScreen> createState() =>
      _GuardianTrendsUpgradeScreenState();
}

class _GuardianTrendsUpgradeScreenState
    extends State<GuardianTrendsUpgradeScreen> {
  String activePeriod = '7일';
  String activeMetric = 'sleep';

  static const List<String> _periods = <String>['7일', '30일', '90일'];

  static const List<Map<String, Object>> _metrics = <Map<String, Object>>[
    <String, Object>{
      'key': 'sleep',
      'label': '수면',
      'icon': 'Moon',
      'color': Color(0xFF0EA5E9),
      'avg': 67,
    },
    <String, Object>{
      'key': 'stress',
      'label': '스트레스',
      'icon': 'Heart',
      'color': Color(0xFFF59E0B),
      'avg': 46,
    },
    <String, Object>{
      'key': 'rhythm',
      'label': '생체리듬',
      'icon': 'Clock',
      'color': Color(0xFF1B7A4B),
      'avg': 71,
    },
    <String, Object>{
      'key': 'fatigue',
      'label': '피로도',
      'icon': 'Zap',
      'color': Color(0xFF7C3AED),
      'avg': 39,
    },
  ];

  static const List<Map<String, dynamic>> _data7 = <Map<String, dynamic>>[
    <String, dynamic>{
      'd': '3/4',
      'sleep': 72,
      'stress': 38,
      'rhythm': 78,
      'fatigue': 30,
    },
    <String, dynamic>{
      'd': '3/5',
      'sleep': 68,
      'stress': 42,
      'rhythm': 75,
      'fatigue': 35,
    },
    <String, dynamic>{
      'd': '3/6',
      'sleep': 60,
      'stress': 55,
      'rhythm': 65,
      'fatigue': 48,
    },
    <String, dynamic>{
      'd': '3/7',
      'sleep': 65,
      'stress': 50,
      'rhythm': 68,
      'fatigue': 42,
    },
    <String, dynamic>{
      'd': '3/8',
      'sleep': 70,
      'stress': 45,
      'rhythm': 70,
      'fatigue': 38,
    },
    <String, dynamic>{
      'd': '3/9',
      'sleep': 75,
      'stress': 40,
      'rhythm': 76,
      'fatigue': 32,
    },
    <String, dynamic>{
      'd': '3/10',
      'sleep': 62,
      'stress': 52,
      'rhythm': 64,
      'fatigue': 45,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Map<String, Object> metricData = _metrics.firstWhere(
      (Map<String, Object> item) => item['key'] == activeMetric,
      orElse: () => _metrics.first,
    );
    final Color metricColor = metricData['color']! as Color;
    final List<double> values = _data7
        .map(
          (Map<String, dynamic> row) =>
              ((row[activeMetric] as int?) ?? 0).toDouble(),
        )
        .toList(growable: false);
    final List<String> labels = _data7
        .map((Map<String, dynamic> row) => row['d']! as String)
        .toList(growable: false);
    final double avg = (metricData['avg']! as int).toDouble();

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Row(
            children: <Widget>[
              InkWell(
                onTap: () => Navigator.maybePop(context),
                borderRadius: BorderRadius.circular(18),
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: LucideIcon(
                      reactName: 'ArrowLeft',
                      size: 22,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '변화 추이',
                style: AppTypography.title16.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: _periods
                    .map((String p) {
                      final bool selected = activePeriod == p;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: InkWell(
                            onTap: () => setState(() => activePeriod = p),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFF1B7A4B)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF1B7A4B)
                                      : const Color(0xFFE5E7EB),
                                ),
                              ),
                              child: Text(
                                p,
                                style: AppTypography.body13.copyWith(
                                  color: selected
                                      ? Colors.white
                                      : const Color(0xFF6B7280),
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
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: _metrics
                      .map((Map<String, Object> item) {
                        final bool selected = activeMetric == item['key'];
                        final Color color = item['color']! as Color;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: InkWell(
                            onTap: () => setState(
                              () => activeMetric = item['key']! as String,
                            ),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: selected ? color : Colors.white,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: selected
                                      ? color
                                      : const Color(0xFFE5E7EB),
                                ),
                              ),
                              child: Row(
                                children: <Widget>[
                                  LucideIcon(
                                    reactName: item['icon']! as String,
                                    size: 14,
                                    color: selected
                                        ? Colors.white
                                        : const Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    item['label']! as String,
                                    style: AppTypography.body12.copyWith(
                                      color: selected
                                          ? Colors.white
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
              _AppCard(
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      height: 200,
                      child: _GuardianTrendChart(
                        values: values,
                        labels: labels,
                        avg: avg,
                        color: metricColor,
                      ),
                    ),
                    Row(
                      children: <Widget>[
                        Container(
                          width: 24,
                          height: 1,
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: metricColor.withValues(alpha: 0.4),
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '개인 평균: ${metricData['avg']}',
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'AI 해석',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '최근 7일간 수면 회복 점수가 점진적으로 하락하고 있어요. 캠프 3일차부터 스트레스 지수도 함께 올라가는 패턴이 보여요. 생체리듬은 비교적 유지되고 있어 긍정적이에요.',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF374151),
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '이 해석은 참고용이며 의료 진단이 아닙니다.',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '이번 주 특징',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
                      <String, String>{
                        'title': '수면 규칙성',
                        'desc': '취침/기상 시간이 불규칙해지는 추세',
                        'status': 'caution',
                      },
                      <String, String>{
                        'title': '스트레스 분절',
                        'desc': '낮 시간에 급등 후 저녁에 회복',
                        'status': 'caution',
                      },
                      <String, String>{
                        'title': '회복 패턴',
                        'desc': '프로그램 참여 후 지표가 일시 개선됨',
                        'status': 'normal',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, String>> entry,
                    ) {
                      final Map<String, String> item = entry.value;
                      final bool caution = item['status'] == 'caution';
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: caution
                                    ? const Color(0xFFF59E0B)
                                    : const Color(0xFF22C55E),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    item['title']!,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item['desc']!,
                                    style: AppTypography.body11.copyWith(
                                      color: const Color(0xFF6B7280),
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
            ],
          ),
        ),
      ],
    );
  }
}

class _GuardianTrendChart extends StatelessWidget {
  const _GuardianTrendChart({
    required this.values,
    required this.labels,
    required this.avg,
    required this.color,
  });

  final List<double> values;
  final List<String> labels;
  final double avg;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        const double leftAxis = 28;
        const double bottomAxis = 18;
        final double chartWidth = (constraints.maxWidth - leftAxis).clamp(
          0,
          double.infinity,
        );
        final double chartHeight = (constraints.maxHeight - bottomAxis).clamp(
          0,
          double.infinity,
        );
        return Stack(
          children: <Widget>[
            Positioned(
              left: leftAxis,
              top: 0,
              width: chartWidth,
              height: chartHeight,
              child: CustomPaint(
                painter: _GuardianTrendChartPainter(
                  values: values,
                  avg: avg,
                  color: color,
                ),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              width: leftAxis - 4,
              height: chartHeight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const <String>['100', '75', '50', '25', '0']
                    .map((String t) {
                      return Text(
                        t,
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF9CA3AF),
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ),
            Positioned(
              left: leftAxis,
              bottom: 0,
              width: chartWidth,
              height: bottomAxis,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: labels
                    .map((String label) {
                      return Text(
                        label,
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GuardianTrendChartPainter extends CustomPainter {
  const _GuardianTrendChartPainter({
    required this.values,
    required this.avg,
    required this.color,
  });

  final List<double> values;
  final double avg;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint grid = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFFF3F4F6);
    for (int i = 0; i <= 4; i += 1) {
      final double y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    if (values.length > 1) {
      for (int i = 0; i < values.length; i += 1) {
        final double x = size.width * i / (values.length - 1);
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
      }
    }

    final double avgY = size.height - (avg.clamp(0, 100) / 100) * size.height;
    final Paint avgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color.withValues(alpha: 0.4);
    const double dash = 5;
    const double gap = 3;
    double x = 0;
    while (x < size.width) {
      final double end = math.min(x + dash, size.width);
      canvas.drawLine(Offset(x, avgY), Offset(end, avgY), avgPaint);
      x += dash + gap;
    }

    if (values.isEmpty) return;
    final Path path = Path();
    for (int i = 0; i < values.length; i += 1) {
      final double xPos = values.length == 1
          ? size.width / 2
          : size.width * i / (values.length - 1);
      final double yPos =
          size.height - (values[i].clamp(0, 100) / 100) * size.height;
      if (i == 0) {
        path.moveTo(xPos, yPos);
      } else {
        path.lineTo(xPos, yPos);
      }
    }
    final Paint line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, line);

    final Paint dot = Paint()..color = color;
    for (int i = 0; i < values.length; i += 1) {
      final double xPos = values.length == 1
          ? size.width / 2
          : size.width * i / (values.length - 1);
      final double yPos =
          size.height - (values[i].clamp(0, 100) / 100) * size.height;
      canvas.drawCircle(Offset(xPos, yPos), 3, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _GuardianTrendChartPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.avg != avg ||
        oldDelegate.color != color;
  }
}

class GuardianRiskUpgradeScreen extends StatelessWidget {
  const GuardianRiskUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> events = <Map<String, Object>>[
      <String, Object>{
        'time': '오늘 오전 8:20',
        'title': '수면 회복 점수 55 (3일 연속 하락)',
        'desc': '62→58→55로 지속 하락. 취침 시간이 불규칙해지고 있어요.',
        'tag': '관리필요',
        'dot': const Color(0xFFDC2626),
        'chipBg': const Color(0xFFFEE2E2),
        'chipFg': const Color(0xFFEF4444),
      },
      <String, Object>{
        'time': '어제 오후 3:10',
        'title': '스트레스 지수 일시 68 도달',
        'desc': '평소 42 수준에서 68까지 급등 후 저녁에 50으로 회복.',
        'tag': '주의',
        'dot': const Color(0xFFF59E0B),
        'chipBg': const Color(0xFFFFEDD5),
        'chipFg': const Color(0xFFFB923C),
      },
      <String, Object>{
        'time': '3/8 오전 9:00',
        'title': '프로그램 2회 연속 불참',
        'desc': '명상 프로그램과 걷기 프로그램에 불참했어요.',
        'tag': '주의',
        'dot': const Color(0xFFF59E0B),
        'chipBg': const Color(0xFFFFEDD5),
        'chipFg': const Color(0xFFFB923C),
      },
    ];

    final List<Map<String, Object>> actions = <Map<String, Object>>[
      <String, Object>{
        'icon': 'Phone',
        'title': '안부 전화',
        'desc': '편안한 톤으로 수면 상태를 여쭤보세요',
        'bg': const Color(0xFFE8F5EE),
        'fg': const Color(0xFF1B7A4B),
      },
      <String, Object>{
        'icon': 'MessageSquare',
        'title': '코디네이터 상담',
        'desc': '현장에서의 관찰 사항을 공유받으세요',
        'bg': const Color(0xFFE0F2FE),
        'fg': const Color(0xFF0EA5E9),
      },
      <String, Object>{
        'icon': 'Clock',
        'title': '생활 루틴 점검',
        'desc': '취침/기상 시간, 카페인 섭취를 체크해보세요',
        'bg': const Color(0xFFF3E8FF),
        'fg': const Color(0xFF7C3AED),
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '위험 신호 상세'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'AlertTriangle',
                    size: 16,
                    color: Color(0xFFDC2626),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '현재 주요 위험 신호',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '수면 회복 점수가 3일 연속 하락하고 있어요. 생활 리듬 점검이 권장됩니다.',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF374151),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('위험 트리거 로그', style: AppTypography.title15),
              const SizedBox(height: 10),
              ...List<Widget>.generate(events.length, (int i) {
                final Map<String, Object> e = events[i];
                final bool isLast = i == events.length - 1;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 32,
                      child: Column(
                        children: <Widget>[
                          Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF3F4F6),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: e['dot']! as Color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                          if (!isLast)
                            Container(
                              width: 1,
                              height: 86,
                              color: const Color(0xFFE5E7EB),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2, bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    e['title']! as String,
                                    style: AppTypography.title15.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: e['chipBg']! as Color,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    e['tag']! as String,
                                    style: AppTypography.body10.copyWith(
                                      color: e['chipFg']! as Color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              e['desc']! as String,
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              e['time']! as String,
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('권장 조치', style: AppTypography.title15),
              const SizedBox(height: 6),
              ...List<Widget>.generate(actions.length, (int i) {
                final Map<String, Object> action = actions[i];
                final bool isLast = i == actions.length - 1;
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: isLast
                        ? null
                        : const Border(
                            bottom: BorderSide(color: Color(0xFFE5E7EB)),
                          ),
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: action['bg']! as Color,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: LucideIcon(
                            reactName: action['icon']! as String,
                            size: 17,
                            color: action['fg']! as Color,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              action['title']! as String,
                              style: AppTypography.title15.copyWith(
                                color: const Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              action['desc']! as String,
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      const LucideIcon(
                        reactName: 'ChevronRight',
                        size: 16,
                        color: Color(0xFF9CA3AF),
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
          height: 52,
          child: ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const LucideIcon(
              reactName: 'Phone',
              size: 15,
              color: Colors.white,
            ),
            label: Text(
              '안부 전화하기',
              style: AppTypography.title16.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/guardian/inquiry'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF0EA5E9),
              side: const BorderSide(color: Color(0xFF0EA5E9)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const LucideIcon(
              reactName: 'MessageSquare',
              size: 15,
              color: Color(0xFF0EA5E9),
            ),
            label: Text(
              '코디네이터에게 전달',
              style: AppTypography.title16.copyWith(
                color: const Color(0xFF0EA5E9),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class GuardianReportUpgradeScreen extends StatefulWidget {
  const GuardianReportUpgradeScreen({super.key});

  @override
  State<GuardianReportUpgradeScreen> createState() =>
      _GuardianReportUpgradeScreenState();
}

class _GuardianReportUpgradeScreenState
    extends State<GuardianReportUpgradeScreen> {
  String tab = 'weekly';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Row(
            children: <Widget>[
              InkWell(
                onTap: () => Navigator.maybePop(context),
                borderRadius: BorderRadius.circular(18),
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: LucideIcon(
                      reactName: 'ArrowLeft',
                      size: 22,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '리포트',
                style: AppTypography.title16.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
              const Spacer(),
              const SizedBox(
                width: 36,
                height: 36,
                child: Center(
                  child: LucideIcon(
                    reactName: 'Share2',
                    size: 18,
                    color: Color(0xFF374151),
                  ),
                ),
              ),
              const SizedBox(
                width: 36,
                height: 36,
                child: Center(
                  child: LucideIcon(
                    reactName: 'Download',
                    size: 18,
                    color: Color(0xFF374151),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppShadows.card,
                ),
                child: Row(
                  children: <String>['weekly', 'monthly']
                      .map(
                        (String t) => Expanded(
                          child: InkWell(
                            onTap: () => setState(() => tab = t),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              height: 36,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: tab == t
                                    ? AppColors.primary
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                t == 'weekly' ? '주간' : '월간',
                                style: AppTypography.body13.copyWith(
                                  color: tab == t
                                      ? Colors.white
                                      : const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Column(
                  children: <Widget>[
                    Text(
                      '2026년 3월 1주차',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '3/4 (월) ~ 3/10 (일)',
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '핵심 지표 요약',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, Object>>[
                      <String, Object>{
                        'icon': 'Moon',
                        'label': '수면 회복',
                        'avg': '67',
                        'change': -5,
                      },
                      <String, Object>{
                        'icon': 'Heart',
                        'label': '스트레스',
                        'avg': '46',
                        'change': 4,
                      },
                      <String, Object>{
                        'icon': 'Clock',
                        'label': '리듬 안정도',
                        'avg': '71',
                        'change': -2,
                      },
                      <String, Object>{
                        'icon': 'Zap',
                        'label': '피로도',
                        'avg': '39',
                        'change': 3,
                      },
                      <String, Object>{
                        'icon': 'Activity',
                        'label': '활동량',
                        'avg': '양호',
                        'change': 0,
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, Object>> entry,
                    ) {
                      final int change = entry.value['change']! as int;
                      final Color trendColor = change == 0
                          ? const Color(0xFF9CA3AF)
                          : const Color(0xFFEF4444);
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            LucideIcon(
                              reactName: entry.value['icon']! as String,
                              size: 16,
                              color: const Color(0xFF6B7280),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                entry.value['label']! as String,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF374151),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 42,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  entry.value['avg']! as String,
                                  style: AppTypography.body14.copyWith(
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 42,
                              child: change == 0
                                  ? const SizedBox()
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: <Widget>[
                                        LucideIcon(
                                          reactName: change > 0
                                              ? 'TrendingUp'
                                              : 'TrendingDown',
                                          size: 10,
                                          color: trendColor,
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          change > 0 ? '+$change' : '$change',
                                          style: AppTypography.body10.copyWith(
                                            color: trendColor,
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
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '수면 / 스트레스 일별',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const SizedBox(
                      height: 152,
                      child: _DualBarWeeklyChart(
                        labels: <String>['월', '화', '수', '목', '금', '토', '일'],
                        first: <double>[72, 68, 60, 65, 70, 75, 62],
                        second: <double>[38, 42, 55, 50, 45, 40, 52],
                        firstColor: Color(0xFF0EA5E9),
                        secondColor: Color(0xFFD9A762),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '다음 주 권장',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
                      <String, String>{
                        'label': '수면',
                        'desc': '취침 시간을 일정하게 유지하는 것이 도움이 될 수 있어요',
                      },
                      <String, String>{
                        'label': '활동',
                        'desc': '가벼운 아침 산책을 포함하면 리듬 안정에 도움이 될 수 있어요',
                      },
                      <String, String>{
                        'label': '사회활동',
                        'desc': '그룹 프로그램 참여를 유지하시면 좋아요',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, String>> entry,
                    ) {
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              entry.value['label']!,
                              style: AppTypography.body12.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              entry.value['desc']!,
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF6B7280),
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const LucideIcon(
                    reactName: 'Share2',
                    size: 16,
                    color: Colors.white,
                  ),
                  label: const Text('가족에게 공유'),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '이 리포트는 의료 진단이 아닌 생활 건강 참고 자료입니다.',
                textAlign: TextAlign.center,
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GuardianProgramsUpgradeScreen extends StatelessWidget {
  const GuardianProgramsUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '프로그램 참여 현황'),
        const SizedBox(height: 10),
        _AppCard(
          child: Row(
            children: <Widget>[
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 4),
                ),
                child: Text(
                  '78%',
                  style: AppTypography.title16.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '이번 주 참여율',
                    style: AppTypography.body14.copyWith(
                      color: const Color(0xFF111827),
                    ),
                  ),
                  Text(
                    '10개 중 7개 프로그램 참여',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('오늘 프로그램', style: AppTypography.title15),
              const SizedBox(height: 6),
              ...<Map<String, String>>[
                <String, String>{
                  'name': '아침 명상',
                  'time': '07:30',
                  'status': 'done',
                  'satisfaction': '좋음',
                },
                <String, String>{
                  'name': '숲길 걷기',
                  'time': '09:00',
                  'status': 'done',
                  'satisfaction': '보통',
                },
                <String, String>{
                  'name': '치유 요가',
                  'time': '11:00',
                  'status': 'missed',
                },
                <String, String>{
                  'name': '자연식 요리',
                  'time': '14:00',
                  'status': 'upcoming',
                },
                <String, String>{
                  'name': '저녁 명상',
                  'time': '19:00',
                  'status': 'upcoming',
                },
              ].map((Map<String, String> p) {
                final String status = p['status']!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        status == 'done'
                            ? Icons.check_circle
                            : status == 'missed'
                            ? Icons.cancel
                            : Icons.access_time,
                        size: 16,
                        color: status == 'done'
                            ? const Color(0xFF22C55E)
                            : status == 'missed'
                            ? const Color(0xFFEF4444)
                            : const Color(0xFF9CA3AF),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              p['name']!,
                              style: AppTypography.body12.copyWith(
                                color: status == 'missed'
                                    ? const Color(0xFF9CA3AF)
                                    : const Color(0xFF111827),
                                decoration: status == 'missed'
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            Text(
                              p['time']!,
                              style: AppTypography.body10.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (p.containsKey('satisfaction'))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5EE),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            p['satisfaction']!,
                            style: AppTypography.body10.copyWith(
                              color: AppColors.primary,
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
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5EE),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'MessageSquare',
                    size: 14,
                    color: Color(0xFF1B7A4B),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '참여 독려 메시지 예시',
                    style: AppTypography.body12.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '"어머니, 오늘 아침 명상 잘 하셨네요! 내일 숲길 걷기도 함께하시면 좋을 것 같아요."',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF374151),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '메시지를 복사하여 직접 전송해주세요.',
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class GuardianInquiryUpgradeScreen extends StatefulWidget {
  const GuardianInquiryUpgradeScreen({super.key});

  @override
  State<GuardianInquiryUpgradeScreen> createState() =>
      _GuardianInquiryUpgradeScreenState();
}

class _GuardianInquiryUpgradeScreenState
    extends State<GuardianInquiryUpgradeScreen> {
  String tab = 'message';
  int selectedTemplate = -1;
  String selectedSlot = '';
  String memo = '';

  @override
  Widget build(BuildContext context) {
    const List<String> templates = <String>[
      '수면 상태가 걱정됩니다',
      '식사를 잘 하고 계신지 궁금합니다',
      '기분/정서 상태가 어떤지 알고 싶습니다',
      '프로그램 참여 상황을 여쭙고 싶습니다',
      '기타 문의',
    ];
    const List<String> slots = <String>[
      '09:00',
      '10:00',
      '11:00',
      '14:00',
      '15:00',
      '16:00',
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '코디네이터 문의'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: AppShadows.card,
          ),
          child: Row(
            children: <String>['message', 'call']
                .map(
                  (String t) => Expanded(
                    child: InkWell(
                      onTap: () => setState(() => tab = t),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: tab == t
                              ? AppColors.primary
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            LucideIcon(
                              reactName: t == 'message'
                                  ? 'MessageSquare'
                                  : 'Phone',
                              size: 13,
                              color: tab == t
                                  ? Colors.white
                                  : AppColors.mutedForeground,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              t == 'message' ? '메시지 문의' : '통화 예약',
                              style: AppTypography.body12.copyWith(
                                color: tab == t
                                    ? Colors.white
                                    : AppColors.mutedForeground,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: 10),
        if (tab == 'message') ...<Widget>[
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('사전 질문 선택', style: AppTypography.title15),
                const SizedBox(height: 12),
                ...List<Widget>.generate(templates.length, (int i) {
                  final bool selected = i == selectedTemplate;
                  final bool isLast = i == templates.length - 1;
                  return InkWell(
                    onTap: () => setState(() => selectedTemplate = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: isLast
                            ? null
                            : const Border(
                                bottom: BorderSide(color: Color(0xFFE5E7EB)),
                              ),
                      ),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? AppColors.primary
                                    : const Color(0xFFD1D5DB),
                                width: 2,
                              ),
                              color: selected
                                  ? AppColors.primary
                                  : Colors.white,
                            ),
                            child: selected
                                ? Center(
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              templates[i],
                              style: AppTypography.body14.copyWith(
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('추가 메모 (선택)', style: AppTypography.body13),
                const SizedBox(height: 8),
                TextField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: '궁금한 점을 자유롭게 작성해주세요',
                    hintStyle: AppTypography.body12.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (String value) => memo = value,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 56,
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(
                Icons.send_rounded,
                size: 16,
                color: Colors.white,
              ),
              label: Text(
                '문의 보내기',
                style: AppTypography.title16.copyWith(color: Colors.white),
              ),
            ),
          ),
        ] else ...<Widget>[
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('날짜 선택', style: AppTypography.title15),
                const SizedBox(height: 8),
                SizedBox(
                  height: 32,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children:
                        const <String>[
                              '3/11(화)',
                              '3/12(수)',
                              '3/13(목)',
                              '3/14(금)',
                            ]
                            .map(
                              (String d) => Padding(
                                padding: EdgeInsets.only(right: 6),
                                child: Chip(
                                  label: Text(d),
                                  backgroundColor: Color(0xFFF7F8FA),
                                  side: BorderSide(color: Color(0xFFE5E7EB)),
                                ),
                              ),
                            )
                            .toList(growable: false),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('시간 선택', style: AppTypography.title15),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: slots
                      .map((String s) {
                        final bool selected = selectedSlot == s;
                        return InkWell(
                          onTap: () => setState(() => selectedSlot = s),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            width: 78,
                            height: 38,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.background,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: selected
                                    ? AppColors.primary
                                    : AppColors.border,
                              ),
                            ),
                            child: Text(
                              s,
                              style: AppTypography.body12.copyWith(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF374151),
                              ),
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
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              icon: const LucideIcon(
                reactName: 'Calendar',
                size: 14,
                color: Colors.white,
              ),
              label: const Text('통화 예약하기'),
            ),
          ),
        ],
        const SizedBox(height: 8),
        Text(
          '참가자 동의 범위를 넘는 정보는 코디네이터도 공유하지 않습니다.',
          textAlign: TextAlign.center,
          style: AppTypography.body10.copyWith(color: const Color(0xFF9CA3AF)),
        ),
      ],
    );
  }
}

class GuardianConsentUpgradeScreen extends StatelessWidget {
  const GuardianConsentUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List<Map<String, Object>> scopes = <Map<String, Object>>[
      <String, Object>{
        'label': '위험 신호만 공유',
        'desc': '관리필요 수준의 알림만 전달돼요',
        'active': true,
      },
      <String, Object>{
        'label': '요약 + 7일 추이',
        'desc': '핵심 지표와 주간 변화를 확인할 수 있어요',
        'active': true,
      },
      <String, Object>{
        'label': '상세 (선택 지표)',
        'desc': '수면/스트레스/활동 등 개별 지표를 볼 수 있어요',
        'active': false,
      },
    ];
    const List<Map<String, Object>> metrics = <Map<String, Object>>[
      <String, Object>{'label': '수면 회복 점수', 'shared': true},
      <String, Object>{'label': '스트레스 지수', 'shared': true},
      <String, Object>{'label': '생체리듬 안정도', 'shared': true},
      <String, Object>{'label': '피로도', 'shared': false},
      <String, Object>{'label': '혈관 단계', 'shared': false},
      <String, Object>{'label': '기분 체크', 'shared': false},
      <String, Object>{'label': '인지 루틴 달성', 'shared': false},
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '공유 동의 상태'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF1E8),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const LucideIcon(
                reactName: 'Shield',
                size: 16,
                color: Color(0xFFEA580C),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('참가자가 설정한 공유 범위', style: AppTypography.body13),
                    Text(
                      '이 설정은 참가자(김영숙님)의 앱에서만 변경할 수 있어요.\n보호자는 동의 범위 내에서만 정보를 확인할 수 있습니다.',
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
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('공유 범위', style: AppTypography.title15),
              const SizedBox(height: 6),
              ...scopes.map((Map<String, Object> scope) {
                final bool active = scope['active']! as bool;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Opacity(
                    opacity: active ? 1 : 0.55,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: active
                                ? const Color(0xFFE8F5EE)
                                : const Color(0xFFF3F4F6),
                          ),
                          child: Icon(
                            active ? Icons.visibility : Icons.visibility_off,
                            size: 14,
                            color: active
                                ? AppColors.primary
                                : const Color(0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      scope['label']! as String,
                                      style: AppTypography.body12,
                                    ),
                                  ),
                                  if (active)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8F5EE),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        '허용됨',
                                        style: AppTypography.body10.copyWith(
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              Text(
                                scope['desc']! as String,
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
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('지표별 공유 상태', style: AppTypography.title15),
              const SizedBox(height: 6),
              ...metrics.map((Map<String, Object> m) {
                final bool shared = m['shared']! as bool;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          m['label']! as String,
                          style: AppTypography.body12.copyWith(
                            color: shared
                                ? const Color(0xFF374151)
                                : const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: shared
                              ? const Color(0xFFE8F5EE)
                              : const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          shared ? '공유 중' : '비공개',
                          style: AppTypography.body10.copyWith(
                            color: shared
                                ? AppColors.primary
                                : const Color(0xFF9CA3AF),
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
      ],
    );
  }
}

class GuardianSettingsUpgradeScreen extends StatefulWidget {
  const GuardianSettingsUpgradeScreen({super.key});

  @override
  State<GuardianSettingsUpgradeScreen> createState() =>
      _GuardianSettingsUpgradeScreenState();
}

class _GuardianSettingsUpgradeScreenState
    extends State<GuardianSettingsUpgradeScreen> {
  String alertLevel = 'caution';

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = <Map<String, String>>[
      <String, String>{
        'key': 'risk',
        'label': '위험(관리필요)만',
        'desc': '심각한 변화만 알려드려요',
      },
      <String, String>{
        'key': 'caution',
        'label': '주의 이상',
        'desc': '주의, 관리필요 알림을 받아요',
      },
      <String, String>{
        'key': 'all',
        'label': '전체 알림',
        'desc': '정보성 알림도 모두 받아요',
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '설정'),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Bell',
                    size: 15,
                    color: Color(0xFF374151),
                  ),
                  const SizedBox(width: 6),
                  Text('알림 수신 조건', style: AppTypography.title15),
                ],
              ),
              const SizedBox(height: 8),
              ...options.map((Map<String, String> opt) {
                final bool selected = alertLevel == opt['key'];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => setState(() => alertLevel = opt['key']!),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          width: 18,
                          height: 18,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selected
                                  ? AppColors.primary
                                  : const Color(0xFFD1D5DB),
                              width: 2,
                            ),
                            color: selected ? AppColors.primary : Colors.white,
                          ),
                          child: selected
                              ? Center(
                                  child: Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(opt['label']!, style: AppTypography.body12),
                              Text(
                                opt['desc']!,
                                style: AppTypography.body10.copyWith(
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
              }),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Row(
            children: <Widget>[
              const LucideIcon(
                reactName: 'FileText',
                size: 15,
                color: Color(0xFF374151),
              ),
              const SizedBox(width: 6),
              Expanded(child: Text('리포트 수신', style: AppTypography.title15)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5EE),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '매주 월요일',
                  style: AppTypography.body10.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _settingsNavTile(
          icon: 'Shield',
          label: '공유 동의 상태 확인',
          onTap: () => Navigator.pushNamed(context, '/guardian/consent'),
        ),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'User',
          label: '역할 변경 (참가자 모드)',
          onTap: () => Navigator.pushNamedAndRemoveUntil(
            context,
            '/',
            (Route<dynamic> route) => false,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '개인정보 처리 방침 | 이용약관\n이 앱은 의료 진단 도구가 아닙니다.',
          textAlign: TextAlign.center,
          style: AppTypography.body10.copyWith(color: const Color(0xFF9CA3AF)),
        ),
      ],
    );
  }
}

class GuardianAccessExpiredUpgradeScreen extends StatelessWidget {
  const GuardianAccessExpiredUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              children: <Widget>[
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFF1E8),
                  ),
                  child: const Center(
                    child: LucideIcon(
                      reactName: 'Lock',
                      size: 28,
                      color: Color(0xFFEA580C),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  '접근 기간이 종료되었습니다',
                  style: AppTypography.h2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
                Text(
                  '고라데이 치유마을 · 3월 치유캠프',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  '참여 기간(03.10~03.17)이 종료되어\n해당 캠프 데이터 접근이 제한되었습니다.',
                  style: AppTypography.body11.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const LucideIcon(
                            reactName: 'FileText',
                            size: 14,
                            color: Color(0xFF1B7A4B),
                          ),
                          const SizedBox(width: 6),
                          Text('요약 리포트', style: AppTypography.body13),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '참가자(김영숙님)가 요약 리포트 열람을 허용했습니다.',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/guardian/report'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                          ),
                          icon: const LucideIcon(
                            reactName: 'FileText',
                            size: 14,
                            color: Colors.white,
                          ),
                          label: const Text('요약 리포트 보기'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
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
                          const LucideIcon(
                            reactName: 'Clock',
                            size: 14,
                            color: Color(0xFF9CA3AF),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '일반 데이터',
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '캠프 기간 외 상세 데이터는 참가자 동의에 따라 접근이 제한됩니다.',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pushNamed(context, '/guardian'),
                    child: const Text('보호자 홈으로 돌아가기'),
                  ),
                ),
                TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/explore'),
                  icon: const LucideIcon(
                    reactName: 'Search',
                    size: 14,
                    color: Color(0xFF9CA3AF),
                  ),
                  label: Text(
                    '다음 캠프 찾아보기',
                    style: AppTypography.body11.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ),
                Text(
                  '접근 정책은 참가자의 동의 설정에 따라 결정됩니다.\n문의사항은 치유마을 코디네이터에게 연락해주세요.',
                  textAlign: TextAlign.center,
                  style: AppTypography.body10.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _settingsNavTile({
  required String icon,
  required String label,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16),
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: <Widget>[
          LucideIcon(reactName: icon, size: 15, color: const Color(0xFF374151)),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: AppTypography.body13)),
          const LucideIcon(
            reactName: 'ChevronRight',
            size: 15,
            color: Color(0xFF9CA3AF),
          ),
        ],
      ),
    ),
  );
}

Widget _subPageHeader(
  BuildContext context, {
  required String title,
  String fallbackPath = '/guardian',
}) {
  return Container(
    height: 56,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: AppShadows.card,
    ),
    child: Row(
      children: <Widget>[
        InkWell(
          onTap: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushNamed(context, fallbackPath);
            }
          },
          borderRadius: BorderRadius.circular(18),
          child: const SizedBox(
            width: 36,
            height: 36,
            child: Center(
              child: LucideIcon(
                reactName: 'ArrowLeft',
                size: 18,
                color: Color(0xFF374151),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(title, style: AppTypography.h2),
      ],
    ),
  );
}

class CoordHomeUpgradeScreen extends StatefulWidget {
  const CoordHomeUpgradeScreen({super.key});

  @override
  State<CoordHomeUpgradeScreen> createState() => _CoordHomeUpgradeScreenState();
}

class _CoordHomeUpgradeScreenState extends State<CoordHomeUpgradeScreen> {
  final List<_ChecklistItem> checklist = <_ChecklistItem>[
    _ChecklistItem(id: '1', text: '오전 체크리포트 제출', done: true),
    _ChecklistItem(id: '2', text: '주의 대상자 개별 확인', done: false),
    _ChecklistItem(id: '3', text: '세션 준비물 점검', done: false),
    _ChecklistItem(id: '4', text: '식단 변경사항 확인', done: true),
    _ChecklistItem(id: '5', text: '저녁 체크리포트 준비', done: false),
  ];

  @override
  Widget build(BuildContext context) {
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
                  Row(
                    children: <Widget>[
                      _roleBadge('coordinator'),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/coord/camp-select'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          '캠프 전환',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF0EA5E9),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/select-role'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          '역할 전환',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF0EA5E9),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, '/coord/issues'),
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: 36,
                      height: 36,
                      child: Stack(
                        children: const <Widget>[
                          Center(
                            child: LucideIcon(
                              reactName: 'Bell',
                              size: 20,
                              color: Color(0xFF374151),
                            ),
                          ),
                          Positioned(top: 6, right: 6, child: _RedDot()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '캠프보드',
                  style: AppTypography.h2.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '봄맞이 치유캠프 · 3일차 · 2026.03.12(수)',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              Column(
                children:
                    <Map<String, String>>[
                          <String, String>{
                            'text': '김영숙 수면 점수 55 (관리필요)',
                            'type': 'danger',
                          },
                          <String, String>{
                            'text': '보호자(이OO) 문의 1건 대기',
                            'type': 'caution',
                          },
                          <String, String>{
                            'text': '오후 요가 장소 변경 공지 필요',
                            'type': 'caution',
                          },
                        ]
                        .map((Map<String, String> row) {
                          final bool danger = row['type'] == 'danger';
                          return Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: danger
                                  ? const Color(0xFFFEF2F2)
                                  : const Color(0xFFFFF1E8),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: <Widget>[
                                LucideIcon(
                                  reactName: 'AlertTriangle',
                                  size: 12,
                                  color: danger
                                      ? const Color(0xFFDC2626)
                                      : const Color(0xFFEA580C),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    row['text']!,
                                    style: AppTypography.body11.copyWith(
                                      color: danger
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFFEA580C),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        })
                        .toList(growable: false),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 2.12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children:
                    const <_RoleKpiData>[
                          _RoleKpiData(
                            label: '참가자',
                            value: '32명',
                            icon: 'Users',
                            color: Color(0xFF0EA5E9),
                            background: Color(0xFFE0F2FE),
                          ),
                          _RoleKpiData(
                            label: '측정 완료율',
                            value: '91%',
                            icon: 'Activity',
                            color: Color(0xFF1B7A4B),
                            background: Color(0xFFE8F5EE),
                          ),
                          _RoleKpiData(
                            label: '주의/관리필요',
                            value: '4명',
                            icon: 'AlertTriangle',
                            color: Color(0xFFDC2626),
                            background: Color(0xFFFEF2F2),
                          ),
                          _RoleKpiData(
                            label: '프로그램 참여율',
                            value: '85%',
                            icon: 'BarChart3',
                            color: Color(0xFF7C3AED),
                            background: Color(0xFFF3E8FF),
                          ),
                        ]
                        .map((_RoleKpiData data) => _roleKpiCard(data))
                        .toList(growable: false),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '오늘 일정',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/coord/sessions'),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            children: <Widget>[
                              Text(
                                '세션 관리',
                                style: AppTypography.body11.copyWith(
                                  color: const Color(0xFF0EA5E9),
                                ),
                              ),
                              const SizedBox(width: 2),
                              const LucideIcon(
                                reactName: 'ChevronRight',
                                size: 10,
                                color: Color(0xFF0EA5E9),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
                      <String, String>{
                        'time': '07:30',
                        'name': '아침 명상',
                        'place': '명상실',
                        'capacity': '18/20',
                        'status': 'completed',
                      },
                      <String, String>{
                        'time': '09:00',
                        'name': '숲길 걷기',
                        'place': '치유숲',
                        'capacity': '22/25',
                        'status': 'in_progress',
                      },
                      <String, String>{
                        'time': '11:00',
                        'name': '치유 요가',
                        'place': '다목적실',
                        'capacity': '0/15',
                        'status': 'scheduled',
                      },
                      <String, String>{
                        'time': '14:00',
                        'name': '자연식 요리',
                        'place': '쿠킹홀',
                        'capacity': '0/12',
                        'status': 'scheduled',
                      },
                      <String, String>{
                        'time': '16:00',
                        'name': '숲속 대화',
                        'place': '쉼터',
                        'capacity': '0/20',
                        'status': 'scheduled',
                      },
                      <String, String>{
                        'time': '19:00',
                        'name': '저녁 명상',
                        'place': '명상실',
                        'capacity': '0/20',
                        'status': 'scheduled',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, String>> entry,
                    ) {
                      final Map<String, String> row = entry.value;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 40,
                              child: Text(
                                row['time']!,
                                style: AppTypography.body11.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    row['name']!,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    '${row['place']} · ${row['capacity']}',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _opsBadge(row['status']!, small: true),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const LucideIcon(
                              reactName: 'AlertTriangle',
                              size: 14,
                              color: Color(0xFFDC2626),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '우선 확인 대상',
                              style: AppTypography.body14.copyWith(
                                color: const Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            '/coord/participants',
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            '전체',
                            style: AppTypography.body11.copyWith(
                              color: const Color(0xFF0EA5E9),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
                      <String, String>{
                        'name': '김영숙',
                        'reason': '수면 3일 연속 하락',
                        'badge': 'danger',
                        'group': 'A조',
                      },
                      <String, String>{
                        'name': '박순자',
                        'reason': '스트레스 급등',
                        'badge': 'caution',
                        'group': 'A조',
                      },
                      <String, String>{
                        'name': '이정호',
                        'reason': '측정 2일 누락',
                        'badge': 'missed',
                        'group': 'B조',
                      },
                      <String, String>{
                        'name': '오재석',
                        'reason': '프로그램 2회 불참',
                        'badge': 'caution',
                        'group': 'C조',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, String>> entry,
                    ) {
                      final Map<String, String> row = entry.value;
                      return InkWell(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/coord/participant-detail',
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: entry.key == 0
                                    ? Colors.transparent
                                    : const Color(0xFFF3F4F6),
                              ),
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF7F8FA),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  row['name']![0],
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF374151),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Row(
                                      children: <Widget>[
                                        Text(
                                          row['name']!,
                                          style: AppTypography.body12.copyWith(
                                            color: const Color(0xFF111827),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          row['group']!,
                                          style: AppTypography.body10.copyWith(
                                            color: const Color(0xFF9CA3AF),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      row['reason']!,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              _opsBadge(row['badge']!, small: true),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '오늘 운영 체크리스트',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        Text(
                          '${checklist.where((_ChecklistItem item) => item.done).length}/${checklist.length}',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...checklist.asMap().entries.map((
                      MapEntry<int, _ChecklistItem> entry,
                    ) {
                      final _ChecklistItem item = entry.value;
                      return InkWell(
                        onTap: () => setState(() => item.done = !item.done),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: entry.key == 0
                                    ? Colors.transparent
                                    : const Color(0xFFF3F4F6),
                              ),
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              _coordChecklistIcon(done: item.done),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  item.text,
                                  style: AppTypography.body12.copyWith(
                                    color: item.done
                                        ? const Color(0xFF9CA3AF)
                                        : const Color(0xFF374151),
                                    decoration: item.done
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children:
                    <_QuickRoute>[
                          _QuickRoute(
                            '체크인 시작',
                            'CheckCircle2',
                            '/coord/sessions',
                            const Color(0xFF1B7A4B),
                          ),
                          _QuickRoute(
                            '기록 작성',
                            'Play',
                            '/coord/check-report',
                            const Color(0xFF0EA5E9),
                          ),
                          _QuickRoute(
                            '이슈 등록',
                            'AlertTriangle',
                            '/coord/issues/create',
                            const Color(0xFFDC2626),
                          ),
                        ]
                        .map((_QuickRoute q) {
                          return InkWell(
                            onTap: () => Navigator.pushNamed(context, q.path),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: AppShadows.card,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  LucideIcon(
                                    reactName: q.icon,
                                    size: 20,
                                    color: q.color,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    q.label,
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF374151),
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
      ],
    );
  }
}

class CoordCampSelectUpgradeScreen extends StatelessWidget {
  const CoordCampSelectUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> camps = <Map<String, String>>[
      <String, String>{
        'name': '봄맞이 치유캠프',
        'period': '2026.03.10 ~ 03.20',
        'location': '치유마을 A',
        'status': 'in_progress',
        'participants': '32',
      },
      <String, String>{
        'name': '힐링 위크 4월',
        'period': '2026.04.01 ~ 04.10',
        'location': '치유마을 B',
        'status': 'scheduled',
        'participants': '28',
      },
      <String, String>{
        'name': '겨울 힐링캠프',
        'period': '2026.02.01 ~ 02.10',
        'location': '치유마을 A',
        'status': 'completed',
        'participants': '25',
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '캠프 선택', fallbackPath: '/coord'),
        const SizedBox(height: 10),
        Text(
          '운영할 캠프를 선택하세요',
          style: AppTypography.body12.copyWith(color: const Color(0xFF9CA3AF)),
        ),
        const SizedBox(height: 8),
        ...camps.map(
          (Map<String, String> camp) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, '/coord'),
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
                        Expanded(
                          child: Text(
                            camp['name']!,
                            style: AppTypography.title15,
                          ),
                        ),
                        _statusChip(camp['status']!),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'Calendar',
                          size: 11,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          camp['period']!,
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'MapPin',
                          size: 11,
                          color: Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${camp['location']} · 참가자 ${camp['participants']}명',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CoordSessionsUpgradeScreen extends StatefulWidget {
  const CoordSessionsUpgradeScreen({super.key});

  @override
  State<CoordSessionsUpgradeScreen> createState() =>
      _CoordSessionsUpgradeScreenState();
}

class _CoordSessionsUpgradeScreenState
    extends State<CoordSessionsUpgradeScreen> {
  int _selected = -1;
  String _memoTag = '';

  final List<Map<String, String>> _sessions = <Map<String, String>>[
    <String, String>{
      'id': '1',
      'time': '07:30',
      'name': '아침 명상',
      'place': '명상실',
      'status': 'completed',
      'capacity': '18/20',
      'coordinator': '이코디',
      'prep': '매트, 향초',
    },
    <String, String>{
      'id': '2',
      'time': '09:00',
      'name': '숲길 걷기',
      'place': '치유숲',
      'status': 'in_progress',
      'capacity': '22/25',
      'coordinator': '이코디',
      'prep': '편한 신발, 물',
    },
    <String, String>{
      'id': '3',
      'time': '11:00',
      'name': '치유 요가',
      'place': '다목적실',
      'status': 'scheduled',
      'capacity': '14/15',
      'coordinator': '박코디',
      'prep': '요가매트',
    },
    <String, String>{
      'id': '4',
      'time': '14:00',
      'name': '자연식 요리',
      'place': '쿠킹홀',
      'status': 'scheduled',
      'capacity': '10/12',
      'coordinator': '김코디',
      'prep': '앞치마, 재료',
    },
    <String, String>{
      'id': '5',
      'time': '16:00',
      'name': '숲속 대화',
      'place': '쉼터',
      'status': 'scheduled',
      'capacity': '16/20',
      'coordinator': '이코디',
      'prep': '의자 배치',
    },
  ];

  final List<Map<String, Object?>> _attendees = <Map<String, Object?>>[
    <String, Object?>{'id': '1', 'name': '김영숙', 'checked': null},
    <String, Object?>{'id': '2', 'name': '박순자', 'checked': null},
    <String, Object?>{'id': '3', 'name': '이정호', 'checked': null},
    <String, Object?>{'id': '4', 'name': '최미경', 'checked': null},
    <String, Object?>{'id': '5', 'name': '정상철', 'checked': null},
    <String, Object?>{'id': '6', 'name': '한순애', 'checked': null},
  ];

  void _updateStatus(String id, String status) {
    setState(() {
      for (final Map<String, String> session in _sessions) {
        if (session['id'] == id) {
          session['status'] = status;
          break;
        }
      }
    });
  }

  void _toggleAttendee(String id, bool value) {
    setState(() {
      for (final Map<String, Object?> attendee in _attendees) {
        if (attendee['id'] == id) {
          attendee['checked'] = value;
          break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_selected >= 0) {
      final Map<String, String> session = _sessions[_selected];
      final int checked = _attendees
          .where((Map<String, Object?> attendee) => attendee['checked'] == true)
          .length;
      final int absent = _attendees
          .where(
            (Map<String, Object?> attendee) => attendee['checked'] == false,
          )
          .length;

      return ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () => setState(() => _selected = -1),
                  borderRadius: BorderRadius.circular(999),
                  child: const SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ArrowLeft',
                        size: 22,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  session['name']!,
                  style: AppTypography.title16.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(width: 8),
                _opsBadge(session['status']!, small: true),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: <Widget>[
                _AppCard(
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Row(
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'Clock',
                                  size: 11,
                                  color: Color(0xFF6B7280),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  session['time']!,
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'MapPin',
                                  size: 11,
                                  color: Color(0xFF6B7280),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  session['place']!,
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Row(
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'Users',
                                  size: 11,
                                  color: Color(0xFF6B7280),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${session['capacity']}명',
                                  style: AppTypography.body11.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: <Widget>[
                                const Icon(
                                  Icons.inventory_2_outlined,
                                  size: 12,
                                  color: Color(0xFF6B7280),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    session['prep']!,
                                    style: AppTypography.body11.copyWith(
                                      color: const Color(0xFF6B7280),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: SizedBox(
                              height: 40,
                              child: ElevatedButton.icon(
                                onPressed: () => _updateStatus(
                                  session['id']!,
                                  'in_progress',
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF1B7A4B),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),
                                icon: const LucideIcon(
                                  reactName: 'Play',
                                  size: 14,
                                  color: Colors.white,
                                ),
                                label: Text(
                                  '시작',
                                  style: AppTypography.body12.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SizedBox(
                              height: 40,
                              child: TextButton.icon(
                                onPressed: () =>
                                    _updateStatus(session['id']!, 'scheduled'),
                                style: TextButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFF1E8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                icon: const LucideIcon(
                                  reactName: 'Pause',
                                  size: 14,
                                  color: Color(0xFFEA580C),
                                ),
                                label: Text(
                                  '일시중지',
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFFEA580C),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SizedBox(
                              height: 40,
                              child: TextButton.icon(
                                onPressed: () =>
                                    _updateStatus(session['id']!, 'completed'),
                                style: TextButton.styleFrom(
                                  backgroundColor: const Color(0xFFE0F2FE),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                icon: const LucideIcon(
                                  reactName: 'Square',
                                  size: 14,
                                  color: Color(0xFF0EA5E9),
                                ),
                                label: Text(
                                  '종료',
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFF0EA5E9),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            '체크인',
                            style: AppTypography.body14.copyWith(
                              color: const Color(0xFF111827),
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                '출석 $checked',
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF1B7A4B),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '불참 $absent',
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFFDC2626),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ..._attendees.asMap().entries.map((
                        MapEntry<int, Map<String, Object?>> entry,
                      ) {
                        final Map<String, Object?> attendee = entry.value;
                        final bool? checkedVal = attendee['checked'] as bool?;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: entry.key == 0
                                    ? Colors.transparent
                                    : const Color(0xFFF3F4F6),
                              ),
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  attendee['name']! as String,
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFF111827),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () => _toggleAttendee(
                                  attendee['id']! as String,
                                  true,
                                ),
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: checkedVal == true
                                        ? const Color(0xFF1B7A4B)
                                        : const Color(0xFFF7F8FA),
                                    border: Border.all(
                                      color: checkedVal == true
                                          ? const Color(0xFF1B7A4B)
                                          : const Color(0xFFE5E7EB),
                                    ),
                                  ),
                                  child: Center(
                                    child: LucideIcon(
                                      reactName: 'CheckCircle2',
                                      size: 16,
                                      color: checkedVal == true
                                          ? Colors.white
                                          : const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () => _toggleAttendee(
                                  attendee['id']! as String,
                                  false,
                                ),
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 38,
                                  height: 38,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: checkedVal == false
                                        ? const Color(0xFFEF4444)
                                        : const Color(0xFFF7F8FA),
                                    border: Border.all(
                                      color: checkedVal == false
                                          ? const Color(0xFFEF4444)
                                          : const Color(0xFFE5E7EB),
                                    ),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.close,
                                      size: 16,
                                      color: checkedVal == false
                                          ? Colors.white
                                          : const Color(0xFF9CA3AF),
                                    ),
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
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '세션 특이사항',
                        style: AppTypography.body13.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children:
                            <String>[
                                  '분위기 좋음',
                                  '참여 저조',
                                  '컨디션 체크 필요',
                                  '장비 문제',
                                  '일정 변경',
                                ]
                                .map((String tag) {
                                  final bool selected = _memoTag == tag;
                                  return InkWell(
                                    onTap: () => setState(() => _memoTag = tag),
                                    borderRadius: BorderRadius.circular(999),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? const Color(0xFF0EA5E9)
                                            : const Color(0xFFF3F4F6),
                                        borderRadius: BorderRadius.circular(
                                          999,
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
                                  );
                                })
                                .toList(growable: false),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        minLines: 3,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: '특이사항 메모...',
                          hintStyle: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF7F8FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(12),
                        ),
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFF374151),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0EA5E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      '세션 종료 · 요약 저장',
                      style: AppTypography.body14.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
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
              Text(
                '세션 진행',
                style: AppTypography.title16.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF111827),
                ),
              ),
              Text(
                '오늘 ${_sessions.length}개 세션',
                style: AppTypography.body12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: List<Widget>.generate(_sessions.length, (int index) {
              final Map<String, String> session = _sessions[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => setState(() => _selected = index),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                session['name']!,
                                style: AppTypography.body14.copyWith(
                                  color: const Color(0xFF111827),
                                ),
                              ),
                            ),
                            _opsBadge(session['status']!, small: true),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${session['time']} · ${session['place']}',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'Users',
                                  size: 10,
                                  color: Color(0xFF6B7280),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  session['capacity']!,
                                  style: AppTypography.body10.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 12),
                            Text(
                              '담당: ${session['coordinator']}',
                              style: AppTypography.body10.copyWith(
                                color: const Color(0xFF6B7280),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Row(
                                children: <Widget>[
                                  const Icon(
                                    Icons.inventory_2_outlined,
                                    size: 11,
                                    color: Color(0xFF6B7280),
                                  ),
                                  const SizedBox(width: 3),
                                  Expanded(
                                    child: Text(
                                      session['prep']!,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (session['status'] == 'scheduled') ...<Widget>[
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 34,
                            child: ElevatedButton(
                              onPressed: () =>
                                  setState(() => _selected = index),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1B7A4B),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                              child: Text(
                                '체크인 시작',
                                style: AppTypography.body11.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class CoordCheckReportUpgradeScreen extends StatefulWidget {
  const CoordCheckReportUpgradeScreen({super.key});

  @override
  State<CoordCheckReportUpgradeScreen> createState() =>
      _CoordCheckReportUpgradeScreenState();
}

class _CoordCheckReportUpgradeScreenState
    extends State<CoordCheckReportUpgradeScreen> {
  String view = 'hub';
  int activeParticipant = 0;

  final List<_CoordParticipantCheck> participants = <_CoordParticipantCheck>[
    _CoordParticipantCheck(id: '1', name: '김영숙', group: 'A조'),
    _CoordParticipantCheck(id: '2', name: '박순자', group: 'A조'),
    _CoordParticipantCheck(id: '3', name: '이정호', group: 'B조'),
    _CoordParticipantCheck(id: '4', name: '최미경', group: 'A조'),
    _CoordParticipantCheck(id: '5', name: '정상철', group: 'B조'),
  ];

  String dailyText =
      '오늘 캠프 분위기는 전반적으로 안정적이었습니다. 김영숙님의 수면 하락이 지속되어 주의가 필요합니다. 대부분의 참가자가 오전 프로그램에 적극 참여했으며, 숲길 걷기 만족도가 높았습니다.';
  String tomorrowSuggest = '김영숙님 개별 상담 진행 권장. 오후 프로그램 시간 조정 검토 필요.';

  void _updateParticipant({
    _ThreeLevel? sleep,
    _ThreeLevel? condition,
    _ThreeLevel? mood,
    bool? pain,
    String? memo,
  }) {
    setState(() {
      final _CoordParticipantCheck p = participants[activeParticipant];
      if (sleep != null) p.sleep = sleep;
      if (condition != null) p.condition = condition;
      if (mood != null) p.mood = mood;
      if (pain != null) p.pain = pain;
      if (memo != null) p.memo = memo;
    });
  }

  bool _hasInput(_CoordParticipantCheck p) {
    return p.sleep != null ||
        p.condition != null ||
        p.mood != null ||
        p.pain != null;
  }

  Widget _threeLevelInput({
    required String label,
    required _ThreeLevel? value,
    required ValueChanged<_ThreeLevel> onChanged,
  }) {
    Widget chip(String text, _ThreeLevel level) {
      final bool selected = value == level;
      return InkWell(
        onTap: () => onChanged(level),
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF0EA5E9) : const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            text,
            style: AppTypography.body10.copyWith(
              color: selected ? Colors.white : const Color(0xFF6B7280),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: AppTypography.body12.copyWith(
                color: const Color(0xFF374151),
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: <Widget>[
                chip('좋음', _ThreeLevel.good),
                chip('보통', _ThreeLevel.normal),
                chip('나쁨', _ThreeLevel.bad),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _toggleCheck({
    required String label,
    required bool? value,
    required ValueChanged<bool> onChanged,
  }) {
    final bool yes = value == true;
    final bool no = value == false;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 92,
            child: Text(
              label,
              style: AppTypography.body12.copyWith(
                color: const Color(0xFF374151),
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () => onChanged(true),
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: yes
                          ? const Color(0xFF0EA5E9)
                          : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '있음',
                      style: AppTypography.body10.copyWith(
                        color: yes ? Colors.white : const Color(0xFF6B7280),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => onChanged(false),
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: no
                          ? const Color(0xFF0EA5E9)
                          : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '없음',
                      style: AppTypography.body10.copyWith(
                        color: no ? Colors.white : const Color(0xFF6B7280),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (view == 'hub') {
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
                  '체크리포트',
                  style: AppTypography.title16.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF111827),
                  ),
                ),
                Text(
                  '오늘의 체크 상태를 확인하세요',
                  style: AppTypography.body12.copyWith(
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
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '오늘 리포트',
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...<Map<String, String>>[
                        <String, String>{
                          'label': '오전 체크',
                          'status': 'draft',
                          'view': 'morning',
                        },
                        <String, String>{
                          'label': '저녁 체크',
                          'status': 'pending',
                          'view': 'evening',
                        },
                        <String, String>{
                          'label': '일일 요약',
                          'status': 'pending',
                          'view': 'daily',
                        },
                      ].asMap().entries.map((
                        MapEntry<int, Map<String, String>> entry,
                      ) {
                        final Map<String, String> row = entry.value;
                        final IconData icon = row['view'] == 'morning'
                            ? Icons.wb_sunny_outlined
                            : row['view'] == 'evening'
                            ? Icons.nights_stay_outlined
                            : Icons.bar_chart_outlined;
                        return InkWell(
                          onTap: () => setState(() => view = row['view']!),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: entry.key == 0
                                      ? Colors.transparent
                                      : const Color(0xFFF3F4F6),
                                ),
                              ),
                            ),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFE0F2FE),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      icon,
                                      size: 16,
                                      color: const Color(0xFF0EA5E9),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    row['label']!,
                                    style: AppTypography.body13.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                _opsBadge(row['status']!, small: true),
                                const SizedBox(width: 6),
                                const LucideIcon(
                                  reactName: 'ChevronRight',
                                  size: 14,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1E8),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '⚠ 주의/관리필요 자동 감지',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFFEA580C),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '김영숙(수면 하락 3일), 박순자(스트레스 급등) — 오전 체크 시 우선 확인해주세요.',
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() => view = 'morning'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0EA5E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: const Text('리포트 작성 시작'),
                  ),
                ),
                const SizedBox(height: 12),
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '지난 리포트',
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...<Map<String, String>>[
                        <String, String>{
                          'date': '3/11(화)',
                          'morning': 'completed',
                          'evening': 'completed',
                          'daily': 'completed',
                        },
                        <String, String>{
                          'date': '3/10(월)',
                          'morning': 'completed',
                          'evening': 'completed',
                          'daily': 'submitted',
                        },
                        <String, String>{
                          'date': '3/9(일)',
                          'morning': 'completed',
                          'evening': 'completed',
                          'daily': 'completed',
                        },
                      ].asMap().entries.map((
                        MapEntry<int, Map<String, String>> entry,
                      ) {
                        final Map<String, String> row = entry.value;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: entry.key == 0
                                    ? Colors.transparent
                                    : const Color(0xFFF3F4F6),
                              ),
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  row['date']!,
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFF374151),
                                  ),
                                ),
                              ),
                              _opsBadge(row['morning']!, small: true),
                              const SizedBox(width: 6),
                              _opsBadge(row['evening']!, small: true),
                              const SizedBox(width: 6),
                              _opsBadge(row['daily']!, small: true),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '제출 대상: 관리자(운영팀)',
                  textAlign: TextAlign.center,
                  style: AppTypography.body10.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (view == 'morning' || view == 'evening') {
      final bool isMorning = view == 'morning';
      final _CoordParticipantCheck p = participants[activeParticipant];
      return ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
            ),
            child: Row(
              children: <Widget>[
                InkWell(
                  onTap: () => setState(() => view = 'hub'),
                  borderRadius: BorderRadius.circular(18),
                  child: const SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: LucideIcon(
                        reactName: 'ArrowLeft',
                        size: 22,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${isMorning ? '오전' : '저녁'} 체크리포트',
                  style: AppTypography.body14.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
                const SizedBox(width: 8),
                _opsBadge('draft', small: true),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: <Widget>[
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: List<Widget>.generate(participants.length, (
                      int i,
                    ) {
                      final _CoordParticipantCheck item = participants[i];
                      final bool selected = i == activeParticipant;
                      final bool hasInput = _hasInput(item);
                      final Color bg = selected
                          ? const Color(0xFF0EA5E9)
                          : hasInput
                          ? const Color(0xFFE8F5EE)
                          : Colors.white;
                      final Color text = selected
                          ? Colors.white
                          : hasInput
                          ? const Color(0xFF1B7A4B)
                          : const Color(0xFF6B7280);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: InkWell(
                          onTap: () => setState(() => activeParticipant = i),
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF0EA5E9)
                                    : hasInput
                                    ? const Color(
                                        0xFF1B7A4B,
                                      ).withValues(alpha: 0.2)
                                    : const Color(0xFFE5E7EB),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                item.name,
                                style: AppTypography.body11.copyWith(
                                  color: text,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1E8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '참고: 시스템 감지 — 수면 하락 추세',
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFFEA580C),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${p.name} ',
                        style: AppTypography.body14.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      Text(
                        p.group,
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(height: 1, color: const Color(0xFFF3F4F6)),
                      if (isMorning) ...<Widget>[
                        _threeLevelInput(
                          label: '수면 상태',
                          value: p.sleep,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(sleep: v),
                        ),
                        _threeLevelInput(
                          label: '컨디션',
                          value: p.condition,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(condition: v),
                        ),
                        _threeLevelInput(
                          label: '기분',
                          value: p.mood,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(mood: v),
                        ),
                        _toggleCheck(
                          label: '통증/어지러움',
                          value: p.pain,
                          onChanged: (bool v) => _updateParticipant(pain: v),
                        ),
                      ] else ...<Widget>[
                        _threeLevelInput(
                          label: '피로/스트레스',
                          value: p.condition,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(condition: v),
                        ),
                        _threeLevelInput(
                          label: '사회활동 참여',
                          value: p.mood,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(mood: v),
                        ),
                        _threeLevelInput(
                          label: '취침 준비 상태',
                          value: p.sleep,
                          onChanged: (_ThreeLevel v) =>
                              _updateParticipant(sleep: v),
                        ),
                      ],
                      const SizedBox(height: 8),
                      TextFormField(
                        key: ValueKey<String>('memo-${p.id}-$view'),
                        initialValue: p.memo,
                        onChanged: (String value) =>
                            _updateParticipant(memo: value),
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: '특이사항 메모 (선택)',
                          hintStyle: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                          filled: true,
                          fillColor: AppColors.background,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    if (activeParticipant > 0)
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: OutlinedButton(
                            onPressed: () =>
                                setState(() => activeParticipant -= 1),
                            child: const Text('← 이전'),
                          ),
                        ),
                      ),
                    if (activeParticipant > 0 &&
                        activeParticipant < participants.length - 1)
                      const SizedBox(width: 8),
                    if (activeParticipant < participants.length - 1)
                      Expanded(
                        child: SizedBox(
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () =>
                                setState(() => activeParticipant += 1),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0EA5E9),
                            ),
                            child: const Text('다음 →'),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          onPressed: () {},
                          child: const Text('초안 저장'),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0EA5E9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(
                            Icons.send_rounded,
                            size: 14,
                            color: Colors.white,
                          ),
                          label: const Text('제출'),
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

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Row(
            children: <Widget>[
              InkWell(
                onTap: () => setState(() => view = 'hub'),
                borderRadius: BorderRadius.circular(18),
                child: const SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: LucideIcon(
                      reactName: 'ArrowLeft',
                      size: 22,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '일일 요약 리포트',
                style: AppTypography.body14.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.bar_chart_outlined,
                          size: 14,
                          color: Color(0xFF0EA5E9),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'AI 자동 요약',
                          style: AppTypography.body13.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(width: 6),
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
                            '편집 가능',
                            style: AppTypography.body10.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      key: const ValueKey<String>('daily-summary'),
                      initialValue: dailyText,
                      onChanged: (String value) =>
                          setState(() => dailyText = value),
                      maxLines: 6,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.background,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF374151),
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'AI가 생성한 요약입니다. 내용을 수정할 수 있습니다.',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2FE),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '내일 운영 제안',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextFormField(
                      key: const ValueKey<String>('daily-suggest'),
                      initialValue: tomorrowSuggest,
                      onChanged: (String value) =>
                          setState(() => tomorrowSuggest = value),
                      maxLines: 3,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      style: AppTypography.body11.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '첨부 이슈',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, String>>[
                      <String, String>{
                        'title': '김영숙 수면 3일 하락',
                        'status': 'processing',
                      },
                      <String, String>{
                        'title': '오후 요가 장소 변경',
                        'status': 'completed',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, String>> entry,
                    ) {
                      final Map<String, String> row = entry.value;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                row['title']!,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF374151),
                                ),
                              ),
                            ),
                            _opsBadge(
                              row['status'] == 'processing'
                                  ? 'in_progress'
                                  : 'completed',
                              small: true,
                              label: row['status'] == 'processing'
                                  ? '처리 중'
                                  : '완료',
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () {},
                        child: const Text('초안 저장'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0EA5E9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: const Icon(
                          Icons.send_rounded,
                          size: 14,
                          color: Colors.white,
                        ),
                        label: const Text('관리자에게 제출'),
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
}

enum _ThreeLevel { good, normal, bad }

class _CoordParticipantCheck {
  _CoordParticipantCheck({
    required this.id,
    required this.name,
    required this.group,
  });

  final String id;
  final String name;
  final String group;
  _ThreeLevel? sleep;
  _ThreeLevel? condition;
  _ThreeLevel? mood;
  bool? pain;
  String memo = '';
}

class CoordParticipantsUpgradeScreen extends StatefulWidget {
  const CoordParticipantsUpgradeScreen({super.key});

  @override
  State<CoordParticipantsUpgradeScreen> createState() =>
      _CoordParticipantsUpgradeScreenState();
}

class _CoordParticipantsUpgradeScreenState
    extends State<CoordParticipantsUpgradeScreen> {
  String _search = '';
  String _activeFilter = '전체';

  static const List<String> _filters = <String>[
    '전체',
    '관리필요',
    '주의',
    '측정누락',
    '불참',
    '체크미완료',
  ];

  final List<_CoordOpsParticipant> _participants = <_CoordOpsParticipant>[
    const _CoordOpsParticipant(
      id: '1',
      name: '김영숙',
      age: '51세',
      group: 'A조',
      room: '1동 201호',
      status: 'danger',
      trend: 'down',
      trendLabel: '수면↓3일',
      checkDone: false,
    ),
    const _CoordOpsParticipant(
      id: '2',
      name: '박순자',
      age: '63세',
      group: 'A조',
      room: '1동 202호',
      status: 'caution',
      trend: 'down',
      trendLabel: '스트레스↑',
      checkDone: true,
    ),
    const _CoordOpsParticipant(
      id: '3',
      name: '이정호',
      age: '58세',
      group: 'B조',
      room: '2동 101호',
      status: 'missed',
      trend: 'flat',
      trendLabel: '측정누락',
      checkDone: false,
    ),
    const _CoordOpsParticipant(
      id: '4',
      name: '최미경',
      age: '55세',
      group: 'A조',
      room: '1동 203호',
      status: 'normal',
      trend: 'up',
      trendLabel: '수면↑',
      checkDone: true,
    ),
    const _CoordOpsParticipant(
      id: '5',
      name: '정상철',
      age: '60세',
      group: 'B조',
      room: '2동 102호',
      status: 'normal',
      trend: 'flat',
      trendLabel: '안정',
      checkDone: true,
    ),
    const _CoordOpsParticipant(
      id: '6',
      name: '한순애',
      age: '67세',
      group: 'C조',
      room: '3동 101호',
      status: 'normal',
      trend: 'up',
      trendLabel: '리듬↑',
      checkDone: true,
    ),
    const _CoordOpsParticipant(
      id: '7',
      name: '오재석',
      age: '48세',
      group: 'C조',
      room: '3동 102호',
      status: 'caution',
      trend: 'down',
      trendLabel: '피로↑',
      checkDone: false,
    ),
    const _CoordOpsParticipant(
      id: '8',
      name: '송미란',
      age: '52세',
      group: 'B조',
      room: '2동 103호',
      status: 'normal',
      trend: 'flat',
      trendLabel: '안정',
      checkDone: true,
    ),
  ];

  Color _trendColor(String trend) {
    switch (trend) {
      case 'up':
        return const Color(0xFF22C55E);
      case 'down':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF9CA3AF);
    }
  }

  String _trendIcon(String trend) {
    switch (trend) {
      case 'up':
        return 'TrendingUp';
      case 'down':
        return 'TrendingDown';
      default:
        return 'Minus';
    }
  }

  @override
  Widget build(BuildContext context) {
    const Map<String, int> statusOrder = <String, int>{
      'danger': 0,
      'caution': 1,
      'missed': 2,
      'normal': 3,
    };

    final List<_CoordOpsParticipant> filtered =
        _participants
            .where((_CoordOpsParticipant p) {
              if (_search.isNotEmpty && !p.name.contains(_search)) {
                return false;
              }
              if (_activeFilter == '관리필요') {
                return p.status == 'danger';
              }
              if (_activeFilter == '주의') {
                return p.status == 'caution';
              }
              if (_activeFilter == '측정누락') {
                return p.status == 'missed';
              }
              if (_activeFilter == '체크미완료') {
                return !p.checkDone;
              }
              return true;
            })
            .toList(growable: false)
          ..sort(
            (_CoordOpsParticipant a, _CoordOpsParticipant b) =>
                (statusOrder[a.status] ?? 9) - (statusOrder[b.status] ?? 9),
          );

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
                '참가자 (운영)',
                style: AppTypography.title16.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: <Widget>[
                    const LucideIcon(
                      reactName: 'Search',
                      size: 16,
                      color: Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        onChanged: (String value) =>
                            setState(() => _search = value),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          isCollapsed: true,
                          hintText: '이름 검색',
                          hintStyle: AppTypography.body13.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                        style: AppTypography.body13.copyWith(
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
                  children: _filters
                      .map((String filter) {
                        final bool selected = _activeFilter == filter;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: InkWell(
                            onTap: () => setState(() => _activeFilter = filter),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFF0EA5E9)
                                    : const Color(0xFFF7F8FA),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: selected
                                      ? const Color(0xFF0EA5E9)
                                      : const Color(0xFFE5E7EB),
                                ),
                              ),
                              child: Text(
                                filter,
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
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '${filtered.length}명 · 위험 우선 정렬',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
              const SizedBox(height: 8),
              ...filtered.map((_CoordOpsParticipant p) {
                final Color trendColor = _trendColor(p.trend);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/coord/participant-detail',
                    ),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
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
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF7F8FA),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              p.name.substring(0, 1),
                              style: AppTypography.body13.copyWith(
                                color: const Color(0xFF374151),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Text(
                                      p.name,
                                      style: AppTypography.body13.copyWith(
                                        color: const Color(0xFF111827),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      p.age,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF9CA3AF),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    _opsBadge(p.status, small: true),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: <Widget>[
                                    Text(
                                      '${p.group} · ${p.room}',
                                      style: AppTypography.body11.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    LucideIcon(
                                      reactName: _trendIcon(p.trend),
                                      size: 10,
                                      color: trendColor,
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      p.trendLabel,
                                      style: AppTypography.body11.copyWith(
                                        color: trendColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              p.checkDone
                                  ? const LucideIcon(
                                      reactName: 'CheckCircle2',
                                      size: 14,
                                      color: Color(0xFF22C55E),
                                    )
                                  : const Icon(
                                      Icons.highlight_off_outlined,
                                      size: 14,
                                      color: Color(0xFFD1D5DB),
                                    ),
                              const SizedBox(width: 6),
                              const LucideIcon(
                                reactName: 'ChevronRight',
                                size: 14,
                                color: Color(0xFF9CA3AF),
                              ),
                            ],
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
    );
  }
}

class _CoordOpsParticipant {
  const _CoordOpsParticipant({
    required this.id,
    required this.name,
    required this.age,
    required this.group,
    required this.room,
    required this.status,
    required this.trend,
    required this.trendLabel,
    required this.checkDone,
  });

  final String id;
  final String name;
  final String age;
  final String group;
  final String room;
  final String status;
  final String trend;
  final String trendLabel;
  final bool checkDone;
}

class CoordParticipantDetailUpgradeScreen extends StatefulWidget {
  const CoordParticipantDetailUpgradeScreen({super.key});

  @override
  State<CoordParticipantDetailUpgradeScreen> createState() =>
      _CoordParticipantDetailUpgradeScreenState();
}

class _CoordParticipantDetailUpgradeScreenState
    extends State<CoordParticipantDetailUpgradeScreen> {
  static const List<_CoordDetailMetricData> _metrics = <_CoordDetailMetricData>[
    _CoordDetailMetricData(
      icon: 'Moon',
      label: '수면 회복',
      value: 55,
      status: 'danger',
    ),
    _CoordDetailMetricData(
      icon: 'Heart',
      label: '스트레스',
      value: 52,
      status: 'caution',
    ),
    _CoordDetailMetricData(
      icon: 'Clock',
      label: '리듬 안정도',
      value: 64,
      status: 'caution',
    ),
    _CoordDetailMetricData(
      icon: 'Zap',
      label: '피로도',
      value: 45,
      status: 'caution',
    ),
  ];

  static const List<double> _sleepTrend = <double>[
    74,
    61,
    58,
    62,
    71,
    70,
    68,
    81,
    72,
    73,
    75,
    75,
    75,
    72,
  ];

  static const List<double> _stressTrend = <double>[
    42,
    48,
    38,
    38,
    41,
    43,
    44,
    54,
    54,
    50,
    49,
    52,
    40,
    42,
  ];

  static const List<double> _rhythmTrend = <double>[
    76,
    63,
    70,
    79,
    70,
    73,
    81,
    68,
    79,
    63,
    76,
    75,
    69,
    70,
  ];

  static const List<_CoordDetailTimelineRecord> _timeline =
      <_CoordDetailTimelineRecord>[
        _CoordDetailTimelineRecord(
          date: '3/12 09:20',
          title: '[관찰] 수면',
          description: '어젯밤 취침 지연. 아침에 피곤해하심.',
          color: Color(0xFF6B7280),
          action: '오후 개별 상담 예정',
          actionColor: Color(0xFF0EA5E9),
        ),
        _CoordDetailTimelineRecord(
          date: '3/11 15:30',
          title: '[상담] 기분',
          description: '집이 보고 싶다고 하심. 가족 전화 후 안정됨.',
          color: Color(0xFF0EA5E9),
        ),
        _CoordDetailTimelineRecord(
          date: '3/10 10:00',
          title: '[조치] 컨디션',
          description: '아침 요가 불참. 두통 호소. 휴식 권유.',
          color: Color(0xFFDC2626),
          action: '내일 재확인',
          actionColor: Color(0xFF0EA5E9),
        ),
        _CoordDetailTimelineRecord(
          date: '3/9 14:00',
          title: '[연락] 보호자',
          description: '보호자(이OO) 안부 전화 연결 완료.',
          color: Color(0xFF7C3AED),
        ),
      ];

  static const List<String> _recordTags = <String>[
    '수면',
    '기분',
    '통증',
    '컨디션',
    '보호자',
    '기타',
  ];

  final TextEditingController _memoController = TextEditingController();
  String _selectedTag = '수면';

  @override
  void dispose() {
    _memoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(
          context,
          title: '참가자 상세',
          fallbackPath: '/coord/participants',
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE0F2FE),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '김',
                      style: AppTypography.title16.copyWith(
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              '김영숙',
                              style: AppTypography.title16.copyWith(
                                color: const Color(0xFF111827),
                              ),
                            ),
                            const SizedBox(width: 8),
                            _opsBadge('danger', small: true),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '51세 · 여 · A조 · 1동 201호 · 캠프 3일차',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  _opsBadge('draft', small: true, label: '오늘 체크: 미완료'),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '담당: 이코디',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _metrics.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.48,
          ),
          itemBuilder: (BuildContext context, int index) {
            return _CoordDetailMetricCard(data: _metrics[index]);
          },
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const <Widget>[
              Text('14일 추이', style: AppTypography.title15),
              SizedBox(height: 8),
              SizedBox(
                height: 172,
                child: _CoordParticipantTrendChart(
                  sleep: _sleepTrend,
                  stress: _stressTrend,
                  rhythm: _rhythmTrend,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('현장 기록 타임라인', style: AppTypography.title15),
              const SizedBox(height: 10),
              ...List<Widget>.generate(_timeline.length, (int index) {
                return _CoordDetailTimelineItem(
                  record: _timeline[index],
                  isLast: index == _timeline.length - 1,
                );
              }),
              const SizedBox(height: 8),
              const Divider(height: 1, color: Color(0xFFE5E7EB)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _recordTags
                    .map((String item) {
                      final bool selected = _selectedTag == item;
                      return InkWell(
                        onTap: () => setState(() => _selectedTag = item),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? const Color(0xFFE0F2FE)
                                : const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            item,
                            style: AppTypography.body10.copyWith(
                              color: selected
                                  ? const Color(0xFF0EA5E9)
                                  : const Color(0xFF6B7280),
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
                    child: Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: TextField(
                        controller: _memoController,
                        style: AppTypography.body12,
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: '기록 추가...',
                          hintStyle: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      _memoController.clear();
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0EA5E9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: LucideIcon(
                          reactName: 'Plus',
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('조치 계획 / 다음 확인', style: AppTypography.title15),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCEFFF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '다음 확인 일정',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF0EA5E9),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '3/13(목) 오전 — 수면 상태 재확인 & 개별 상담',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '현재 조치 방향',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '취침 시간 규칙성 관리, 저녁 카페인 제한 권고, 걷기 프로그램 우선 참여',
                      style: AppTypography.body13.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton.icon(
            onPressed: () =>
                Navigator.pushNamed(context, '/coord/check-report'),
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFF0EA5E9),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const LucideIcon(
              reactName: 'FileText',
              size: 14,
              color: Colors.white,
            ),
            label: Text(
              '체크리포트 입력 바로가기',
              style: AppTypography.body14.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: TextButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/coord/escalate'),
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFFEF2F2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const LucideIcon(
              reactName: 'AlertTriangle',
              size: 14,
              color: Color(0xFFDC2626),
            ),
            label: Text(
              '관리자에게 에스컬레이션',
              style: AppTypography.body14.copyWith(
                color: const Color(0xFFDC2626),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CoordDetailMetricData {
  const _CoordDetailMetricData({
    required this.icon,
    required this.label,
    required this.value,
    required this.status,
  });

  final String icon;
  final String label;
  final int value;
  final String status;
}

class _CoordDetailMetricCard extends StatelessWidget {
  const _CoordDetailMetricCard({required this.data});

  final _CoordDetailMetricData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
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
              LucideIcon(
                reactName: data.icon,
                size: 12,
                color: const Color(0xFF6B7280),
              ),
              const SizedBox(width: 4),
              Text(
                data.label,
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                '${data.value}',
                style: AppTypography.h1.copyWith(
                  color: const Color(0xFF111827),
                ),
              ),
              _opsBadge(data.status, small: true),
            ],
          ),
        ],
      ),
    );
  }
}

class _CoordParticipantTrendChart extends StatelessWidget {
  const _CoordParticipantTrendChart({
    required this.sleep,
    required this.stress,
    required this.rhythm,
  });

  final List<double> sleep;
  final List<double> stress;
  final List<double> rhythm;

  @override
  Widget build(BuildContext context) {
    final int count = <int>[
      sleep.length,
      stress.length,
      rhythm.length,
    ].reduce((int a, int b) => a < b ? a : b);
    final List<double> yTicks = const <double>[100, 75, 50, 25, 0];

    return Column(
      children: <Widget>[
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              SizedBox(
                width: 24,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: yTicks
                      .map((double tick) {
                        return Text(
                          tick.toInt().toString(),
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        );
                      })
                      .toList(growable: false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CustomPaint(
                  painter: _CoordParticipantTrendPainter(
                    sleep: sleep.take(count).toList(growable: false),
                    stress: stress.take(count).toList(growable: false),
                    rhythm: rhythm.take(count).toList(growable: false),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            const SizedBox(width: 32),
            Expanded(
              child: Row(
                children: List<Widget>.generate(count, (int index) {
                  return Expanded(
                    child: Text(
                      '${index + 1}',
                      textAlign: TextAlign.center,
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CoordParticipantTrendPainter extends CustomPainter {
  const _CoordParticipantTrendPainter({
    required this.sleep,
    required this.stress,
    required this.rhythm,
  });

  final List<double> sleep;
  final List<double> stress;
  final List<double> rhythm;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint gridPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..strokeWidth = 1;

    const int horizontalSegments = 4;
    for (int i = 0; i <= horizontalSegments; i += 1) {
      final double y = size.height * (i / horizontalSegments);
      _drawDashedLine(canvas, Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (sleep.length > 1) {
      for (int i = 0; i < sleep.length; i += 1) {
        final double x = size.width * (i / (sleep.length - 1));
        _drawDashedLine(
          canvas,
          Offset(x, 0),
          Offset(x, size.height),
          gridPaint,
        );
      }
    }

    _drawSeries(canvas, size, rhythm, const Color(0xFF1B7A4B), 1.6);
    _drawSeries(canvas, size, stress, const Color(0xFFF59E0B), 1.6);
    _drawSeries(canvas, size, sleep, const Color(0xFF0EA5E9), 2.0);
  }

  void _drawSeries(
    Canvas canvas,
    Size size,
    List<double> values,
    Color color,
    double strokeWidth,
  ) {
    if (values.isEmpty) {
      return;
    }

    final Path path = Path();
    for (int i = 0; i < values.length; i += 1) {
      final double x = values.length == 1
          ? size.width / 2
          : size.width * (i / (values.length - 1));
      final double normalized = values[i].clamp(0, 100) / 100;
      final double y = size.height - (normalized * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    canvas.drawPath(path, paint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dash = 3;
    const double gap = 3;
    final Offset delta = end - start;
    final double distance = delta.distance;
    if (distance == 0) {
      return;
    }
    final Offset direction = Offset(delta.dx / distance, delta.dy / distance);
    double drawn = 0;
    while (drawn < distance) {
      final double next = math.min(drawn + dash, distance);
      final Offset from = start + (direction * drawn);
      final Offset to = start + (direction * next);
      canvas.drawLine(from, to, paint);
      drawn = next + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _CoordParticipantTrendPainter oldDelegate) {
    return oldDelegate.sleep != sleep ||
        oldDelegate.stress != stress ||
        oldDelegate.rhythm != rhythm;
  }
}

class _CoordDetailTimelineRecord {
  const _CoordDetailTimelineRecord({
    required this.date,
    required this.title,
    required this.description,
    required this.color,
    this.action,
    this.actionColor = const Color(0xFF0EA5E9),
  });

  final String date;
  final String title;
  final String description;
  final Color color;
  final String? action;
  final Color actionColor;
}

class _CoordDetailTimelineItem extends StatelessWidget {
  const _CoordDetailTimelineItem({required this.record, required this.isLast});

  final _CoordDetailTimelineRecord record;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          width: 32,
          child: Column(
            children: <Widget>[
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: record.color.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: record.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Container(width: 1, height: 72, color: const Color(0xFFE5E7EB)),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(record.title, style: AppTypography.body14),
                    if (record.action != null) ...<Widget>[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: record.actionColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          record.action!,
                          style: AppTypography.body10.copyWith(
                            color: record.actionColor,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  record.description,
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  record.date,
                  style: AppTypography.body11.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class CoordIssuesUpgradeScreen extends StatefulWidget {
  const CoordIssuesUpgradeScreen({super.key});

  @override
  State<CoordIssuesUpgradeScreen> createState() =>
      _CoordIssuesUpgradeScreenState();
}

class _CoordIssuesUpgradeScreenState extends State<CoordIssuesUpgradeScreen> {
  static const List<String> _issueCategories = <String>[
    '건강',
    '안전',
    '운영',
    '숙소',
    '식단',
    '기타',
  ];

  static const List<_CoordIssueData> _issues = <_CoordIssueData>[
    _CoordIssueData(
      title: '김영숙 수면 3일 연속 하락',
      category: '건강',
      status: 'processing',
      priority: 'high',
      assignee: '이코디',
      time: '2시간 전',
      inReport: true,
    ),
    _CoordIssueData(
      title: '오후 요가 장소 변경 필요',
      category: '운영',
      status: 'pending',
      priority: 'medium',
      assignee: '미지정',
      time: '오전',
      inReport: false,
    ),
    _CoordIssueData(
      title: '2동 온수 불량 신고',
      category: '숙소',
      status: 'pending',
      priority: 'medium',
      assignee: '관리팀',
      time: '어제',
      inReport: false,
    ),
    _CoordIssueData(
      title: '참가자 간 마찰 (가벼운)',
      category: '안전',
      status: 'closed',
      priority: 'low',
      assignee: '이코디',
      time: '3/10',
      inReport: true,
    ),
  ];

  static const List<_CoordInquiryData> _inquiries = <_CoordInquiryData>[
    _CoordInquiryData(
      title: '딸(이OO): 어머니 수면 상태 문의',
      from: '보호자',
      status: 'pending',
      time: '오전 10:30',
    ),
    _CoordInquiryData(
      title: '박순자님: 프로그램 변경 요청',
      from: '참가자',
      status: 'processing',
      time: '어제',
    ),
    _CoordInquiryData(
      title: '아들(박OO): 식단 알레르기 문의',
      from: '보호자',
      status: 'closed',
      time: '3/10',
    ),
  ];

  static const List<_CoordNoticeLogData> _noticeLogs = <_CoordNoticeLogData>[
    _CoordNoticeLogData(
      text: '내일 숲길 걷기 장소 변경 안내',
      target: '전체',
      time: '오늘 10:00',
    ),
    _CoordNoticeLogData(text: '오후 요가 준비물: 개인 매트', target: '참가자', time: '어제'),
  ];

  String _tab = 'issues';
  bool _showCreate = false;
  String _newCategory = '건강';
  bool _includeInReport = false;
  String _noticeTarget = '전체';

  final TextEditingController _newTitleController = TextEditingController();
  final TextEditingController _newDescController = TextEditingController();
  final TextEditingController _replyController = TextEditingController();
  final TextEditingController _noticeController = TextEditingController();

  int get _openIssueCount => _issues.where((_CoordIssueData i) {
    return i.status != 'closed';
  }).length;

  int get _pendingInquiryCount => _inquiries.where((_CoordInquiryData i) {
    return i.status == 'pending';
  }).length;

  @override
  void dispose() {
    _newTitleController.dispose();
    _newDescController.dispose();
    _replyController.dispose();
    _noticeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '이슈 · 문의',
                style: AppTypography.h2.copyWith(
                  fontSize: 32 / 2,
                  color: const Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _coordIssuesTabButton(
                      label: '이슈',
                      icon: 'AlertTriangle',
                      count: _openIssueCount,
                      selected: _tab == 'issues',
                      onTap: () => setState(() => _tab = 'issues'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _coordIssuesTabButton(
                      label: '문의',
                      icon: 'MessageSquare',
                      count: _pendingInquiryCount,
                      selected: _tab == 'inquiries',
                      onTap: () => setState(() => _tab = 'inquiries'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _coordIssuesTabButton(
                      label: '공지',
                      icon: 'Bell',
                      count: 0,
                      selected: _tab == 'notice',
                      onTap: () => setState(() => _tab = 'notice'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (_tab == 'issues') ...<Widget>[
                InkWell(
                  onTap: () => setState(() => _showCreate = true),
                  borderRadius: BorderRadius.circular(12),
                  child: const _CoordDashedActionButton(),
                ),
                if (_showCreate) ...<Widget>[
                  const SizedBox(height: 12),
                  _buildCreateIssueCard(),
                ],
                const SizedBox(height: 12),
                ..._issues.map(
                  (_CoordIssueData issue) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _buildIssueCard(issue),
                  ),
                ),
              ] else if (_tab == 'inquiries') ...<Widget>[
                ..._inquiries.map(
                  (_CoordInquiryData inquiry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _buildInquiryCard(inquiry),
                  ),
                ),
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    '참가자 동의 범위 안내가 답변에 자동 삽입됩니다.',
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ),
              ] else ...<Widget>[
                _buildNoticeCard(),
                const SizedBox(height: 10),
                _buildNoticeLogCard(),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCreateIssueCard() {
    return _AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text('새 이슈', style: AppTypography.title15),
              const Spacer(),
              InkWell(
                onTap: () => setState(() => _showCreate = false),
                borderRadius: BorderRadius.circular(14),
                child: const SizedBox(
                  width: 28,
                  height: 28,
                  child: Center(
                    child: LucideIcon(
                      reactName: 'X',
                      size: 14,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: TextField(
              controller: _newTitleController,
              style: AppTypography.body13,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: '이슈 제목',
                hintStyle: AppTypography.body13.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _issueCategories
                .map((String category) {
                  final bool selected = _newCategory == category;
                  return InkWell(
                    onTap: () => setState(() => _newCategory = category),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF0EA5E9)
                            : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        category,
                        style: AppTypography.body10.copyWith(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  );
                })
                .toList(growable: false),
          ),
          const SizedBox(height: 8),
          Container(
            height: 82,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              controller: _newDescController,
              maxLines: null,
              expands: true,
              style: AppTypography.body12,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: '상세 설명...',
                hintStyle: AppTypography.body12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => setState(() => _includeInReport = !_includeInReport),
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _coordChecklistIcon(done: _includeInReport),
                  const SizedBox(width: 8),
                  Text(
                    '리포트에 포함',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _showCreate = false;
                });
                _newTitleController.clear();
                _newDescController.clear();
                _newCategory = '건강';
                _includeInReport = false;
              },
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: const Color(0xFF0EA5E9),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                '등록',
                style: AppTypography.body13.copyWith(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueCard(_CoordIssueData issue) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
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
                    issue.title,
                    style: AppTypography.title15.copyWith(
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
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                _coordIssueCategoryChip(issue.category),
                const SizedBox(width: 6),
                _coordIssueStatusChip(issue.status),
                const SizedBox(width: 6),
                _coordIssuePriorityChip(issue.priority),
              ],
            ),
            const SizedBox(height: 7),
            Text(
              '담당: ${issue.assignee}  ${issue.time}',
              style: AppTypography.body11.copyWith(
                color: const Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInquiryCard(_CoordInquiryData inquiry) {
    return _AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(inquiry.title, style: AppTypography.body13),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              _coordIssueCategoryChip(inquiry.from),
              const SizedBox(width: 6),
              _coordIssueStatusChip(inquiry.status),
              const SizedBox(width: 6),
              Text(
                inquiry.time,
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
          if (inquiry.status != 'closed') ...<Widget>[
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 11),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    alignment: Alignment.center,
                    child: TextField(
                      controller: _replyController,
                      style: AppTypography.body11,
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: '답변 작성 (의료 확정 표현 금지)',
                        hintStyle: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 54,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {
                      _replyController.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xFF0EA5E9),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      '답변',
                      style: AppTypography.body11.copyWith(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNoticeCard() {
    return _AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('공지 작성', style: AppTypography.title15),
          const SizedBox(height: 8),
          Container(
            height: 92,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              controller: _noticeController,
              maxLines: null,
              expands: true,
              style: AppTypography.body12,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: '세션 변경, 준비물 안내 등...',
                hintStyle: AppTypography.body12.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Text(
                '대상:',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF6B7280),
                ),
              ),
              const SizedBox(width: 8),
              ...<String>['전체', '참가자', '보호자'].map((String item) {
                final bool selected = _noticeTarget == item;
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: InkWell(
                    onTap: () => setState(() => _noticeTarget = item),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF0EA5E9)
                            : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        item,
                        style: AppTypography.body11.copyWith(
                          color: selected
                              ? Colors.white
                              : const Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      '예약 발송',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      _noticeController.clear();
                    },
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xFF0EA5E9),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'Bell',
                          size: 12,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '즉시 전송',
                          style: AppTypography.body12.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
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

  Widget _buildNoticeLogCard() {
    return _AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('발송 내역', style: AppTypography.body13),
          const SizedBox(height: 4),
          ...List<Widget>.generate(_noticeLogs.length, (int index) {
            final _CoordNoticeLogData item = _noticeLogs[index];
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: index == 0
                    ? null
                    : const Border(top: BorderSide(color: Color(0xFFF3F4F6))),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    item.text,
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF374151),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0F2FE),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          item.target,
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF0EA5E9),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        item.time,
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CoordIssueData {
  const _CoordIssueData({
    required this.title,
    required this.category,
    required this.status,
    required this.priority,
    required this.assignee,
    required this.time,
    required this.inReport,
  });

  final String title;
  final String category;
  final String status;
  final String priority;
  final String assignee;
  final String time;
  final bool inReport;
}

class _CoordInquiryData {
  const _CoordInquiryData({
    required this.title,
    required this.from,
    required this.status,
    required this.time,
  });

  final String title;
  final String from;
  final String status;
  final String time;
}

class _CoordNoticeLogData {
  const _CoordNoticeLogData({
    required this.text,
    required this.target,
    required this.time,
  });

  final String text;
  final String target;
  final String time;
}

Widget _coordIssuesTabButton({
  required String label,
  required String icon,
  required int count,
  required bool selected,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(10),
    child: Container(
      height: 34,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF0EA5E9) : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          LucideIcon(
            reactName: icon,
            size: 12,
            color: selected ? Colors.white : const Color(0xFF6B7280),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.body12.copyWith(
              color: selected ? Colors.white : const Color(0xFF6B7280),
            ),
          ),
          if (count > 0) ...<Widget>[
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.24)
                    : const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '$count',
                style: AppTypography.body10.copyWith(
                  color: selected ? Colors.white : const Color(0xFFDC2626),
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

Widget _coordIssueCategoryChip(String label) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: const Color(0xFFF3F4F6),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      label,
      style: AppTypography.body10.copyWith(color: const Color(0xFF6B7280)),
    ),
  );
}

Widget _coordIssueStatusChip(String status) {
  final ({String label, Color bg, Color text}) data = switch (status) {
    'processing' => (
      label: '처리 중',
      bg: const Color(0xFFE0F2FE),
      text: const Color(0xFF0EA5E9),
    ),
    'pending' => (
      label: '대기',
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
    ),
    'closed' => (
      label: '완료',
      bg: const Color(0xFFE8F5EE),
      text: const Color(0xFF1B7A4B),
    ),
    _ => (
      label: status,
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
    ),
  };
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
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
          decoration: BoxDecoration(color: data.text, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          data.label,
          style: AppTypography.body10.copyWith(color: data.text),
        ),
      ],
    ),
  );
}

Widget _coordIssuePriorityChip(String priority) {
  final ({String label, Color bg, Color text}) data = switch (priority) {
    'high' => (
      label: '긴급',
      bg: const Color(0xFFFEF2F2),
      text: const Color(0xFFDC2626),
    ),
    'medium' => (
      label: '보통',
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
    ),
    _ => (
      label: '낮음',
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
    ),
  };
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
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

class _CoordDashedActionButton extends StatelessWidget {
  const _CoordDashedActionButton();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _CoordDashedRoundRectPainter(
        color: Color(0xFF0EA5E9),
        radius: 12,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 44,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const LucideIcon(
                reactName: 'Plus',
                size: 14,
                color: Color(0xFF0EA5E9),
              ),
              const SizedBox(width: 4),
              Text(
                '이슈 등록',
                style: AppTypography.body13.copyWith(
                  color: const Color(0xFF0EA5E9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoordDashedRoundRectPainter extends CustomPainter {
  const _CoordDashedRoundRectPainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final RRect rect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final Path path = Path()..addRRect(rect);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = color;

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double next = math.min(distance + 6, metric.length);
        final Path extract = metric.extractPath(distance, next);
        canvas.drawPath(extract, paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CoordDashedRoundRectPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}

class CoordAlertsUpgradeScreen extends StatefulWidget {
  const CoordAlertsUpgradeScreen({super.key});

  @override
  State<CoordAlertsUpgradeScreen> createState() =>
      _CoordAlertsUpgradeScreenState();
}

class _CoordAlertsUpgradeScreenState extends State<CoordAlertsUpgradeScreen> {
  String filter = 'all';
  final List<Map<String, String>> alerts = <Map<String, String>>[
    <String, String>{
      'title': '수면 점수 3일 연속 하락',
      'name': '김영숙',
      'severity': 'high',
      'status': 'pending',
      'time': '오전 8:20',
    },
    <String, String>{
      'title': '스트레스 지수 68 급등',
      'name': '박순자',
      'severity': 'high',
      'status': 'pending',
      'time': '어제 오후',
    },
    <String, String>{
      'title': '피로도 급상승',
      'name': '오재석',
      'severity': 'medium',
      'status': 'in_progress',
      'time': '어제',
    },
    <String, String>{
      'title': '측정 2일 누락',
      'name': '이정호',
      'severity': 'medium',
      'status': 'pending',
      'time': '2일 전',
    },
    <String, String>{
      'title': '수면 패턴 불규칙',
      'name': '한순애',
      'severity': 'low',
      'status': 'completed',
      'time': '3일 전',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> filtered = alerts
        .where((Map<String, String> a) {
          if (filter == 'all') return true;
          if (filter == 'pending') return a['status'] != 'completed';
          return a['status'] == 'completed';
        })
        .toList(growable: false);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '알림 센터', fallbackPath: '/coord'),
        const SizedBox(height: 8),
        Row(
          children:
              <Map<String, String>>[
                    <String, String>{'k': 'all', 'l': '전체'},
                    <String, String>{'k': 'pending', 'l': '미처리'},
                    <String, String>{'k': 'done', 'l': '완료'},
                  ]
                  .map((Map<String, String> item) {
                    final bool selected = filter == item['k'];
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: InkWell(
                          onTap: () => setState(() => filter = item['k']!),
                          borderRadius: BorderRadius.circular(999),
                          child: Container(
                            height: 32,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF0EA5E9)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selected
                                    ? const Color(0xFF0EA5E9)
                                    : AppColors.border,
                              ),
                            ),
                            child: Text(
                              item['l']!,
                              style: AppTypography.body11.copyWith(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFF6B7280),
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
        ...filtered.map((Map<String, String> a) {
          final Color sevColor = a['severity'] == 'high'
              ? const Color(0xFFDC2626)
              : a['severity'] == 'medium'
              ? const Color(0xFFEA580C)
              : const Color(0xFF0EA5E9);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: sevColor.withValues(alpha: 0.13),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.warning_amber_rounded,
                            size: 16,
                            color: sevColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(a['title']!, style: AppTypography.body12),
                            Text(
                              '${a['name']} · ${a['time']}',
                              style: AppTypography.body10.copyWith(
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _statusChip(a['status']!),
                    ],
                  ),
                  if (a['status'] != 'completed') ...<Widget>[
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                setState(() => a['status'] = 'completed'),
                            icon: const Icon(
                              Icons.check_circle,
                              size: 14,
                              color: Color(0xFF1B7A4B),
                            ),
                            label: const Text('확인 완료'),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                Navigator.pushNamed(context, '/coord/escalate'),
                            icon: const LucideIcon(
                              reactName: 'AlertTriangle',
                              size: 14,
                              color: Color(0xFFDC2626),
                            ),
                            label: const Text('에스컬레이션'),
                          ),
                        ),
                      ],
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
}

class CoordSettingsUpgradeScreen extends StatelessWidget {
  const CoordSettingsUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '설정', fallbackPath: '/coord'),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Shield',
                    size: 15,
                    color: Color(0xFF0EA5E9),
                  ),
                  const SizedBox(width: 6),
                  Text('개인정보/동의 정책', style: AppTypography.title15),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '참가자 데이터는 동의 범위 내에서만 열람 가능합니다. 보호자에게 공유할 때는 참가자의 공유 설정을 확인해주세요.',
                style: AppTypography.body11.copyWith(
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Users',
                    size: 15,
                    color: Color(0xFF0EA5E9),
                  ),
                  const SizedBox(width: 6),
                  Text('역할 및 권한', style: AppTypography.title15),
                ],
              ),
              const SizedBox(height: 6),
              _infoRow('현재 역할', '코디네이터'),
              _infoRow('담당 그룹', 'A조, B조'),
              _infoRow('권한 레벨', '케이스 관리 + 보고'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _settingsNavTile(icon: 'FileText', label: '운영 매뉴얼', onTap: () {}),
        const SizedBox(height: 8),
        _settingsNavTile(icon: 'Shield', label: '데이터 보안 안내', onTap: () {}),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'User',
          label: '역할 선택 화면',
          onTap: () => Navigator.pushNamed(context, '/select-role'),
        ),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'Users',
          label: '참가자로 전환',
          onTap: () {
            appState.setMode(UserMode.participant);
            Navigator.pushNamed(context, '/');
          },
        ),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'Shield',
          label: '보호자로 전환',
          onTap: () {
            appState.setMode(UserMode.guardian);
            Navigator.pushNamed(context, '/guardian');
          },
        ),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'Building2',
          label: '관리자로 전환',
          onTap: () {
            appState.setMode(UserMode.admin);
            Navigator.pushNamed(context, '/admin');
          },
        ),
        const SizedBox(height: 8),
        _settingsNavTile(
          icon: 'Accessibility',
          label: '어르신 모드로 전환',
          onTap: () {
            appState.setMode(UserMode.elder);
            Navigator.pushNamed(context, '/elder');
          },
        ),
      ],
    );
  }
}

class AdminParticipantsUpgradeScreen extends StatelessWidget {
  const AdminParticipantsUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> participants = <Map<String, String>>[
      <String, String>{
        'name': '김영숙',
        'group': 'A조',
        'risk': 'pending',
        'sync': '2분 전',
      },
      <String, String>{
        'name': '박순자',
        'group': 'A조',
        'risk': 'scheduled',
        'sync': '7분 전',
      },
      <String, String>{
        'name': '이정호',
        'group': 'B조',
        'risk': 'pending',
        'sync': '13분 전',
      },
      <String, String>{
        'name': '최미경',
        'group': 'B조',
        'risk': 'completed',
        'sync': '19분 전',
      },
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '참가자 전체 현황', fallbackPath: '/admin'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: const <_StatData>[
            _StatData(label: '관리필요', value: '1명', tone: _StatTone.danger),
            _StatData(label: '주의', value: '3명', tone: _StatTone.warning),
            _StatData(label: '정상', value: '4명', tone: _StatTone.success),
          ].map((_StatData s) => _statCard(s)).toList(growable: false),
        ),
        const SizedBox(height: 10),
        ...participants.map(
          (Map<String, String> p) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Row(
                children: <Widget>[
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3E8FF),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      p['name']!.substring(0, 1),
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF7C3AED),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(p['name']!, style: AppTypography.body12),
                        Text(
                          '${p['group']} · 동기화 ${p['sync']}',
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _statusChip(p['risk']!),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class AdminProgramsUpgradeScreen extends StatefulWidget {
  const AdminProgramsUpgradeScreen({super.key});

  @override
  State<AdminProgramsUpgradeScreen> createState() =>
      _AdminProgramsUpgradeScreenState();
}

class _AdminProgramsUpgradeScreenState
    extends State<AdminProgramsUpgradeScreen> {
  String viewMode = 'calendar';
  late int viewYear;
  late int viewMonth;
  String search = '';
  String purposeFilter = '전체';
  final DateTime _today = DateTime.now();

  final List<_AdminProgramItem> programs = <_AdminProgramItem>[
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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
    _AdminProgramItem(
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

  @override
  void initState() {
    super.initState();
    viewYear = _today.year;
    viewMonth = _today.month;
  }

  String _dateStr(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  List<_CalendarCell> _buildCalendarDays() {
    final int firstDay = DateTime(viewYear, viewMonth, 1).weekday % 7;
    final int daysInMonth = DateTime(viewYear, viewMonth + 1, 0).day;
    final int prevMonthDays = DateTime(viewYear, viewMonth, 0).day;
    final List<_CalendarCell> cells = <_CalendarCell>[];

    for (int i = firstDay - 1; i >= 0; i -= 1) {
      final int day = prevMonthDays - i;
      final int month = viewMonth == 1 ? 12 : viewMonth - 1;
      final int year = viewMonth == 1 ? viewYear - 1 : viewYear;
      cells.add(
        _CalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }
    for (int day = 1; day <= daysInMonth; day += 1) {
      cells.add(
        _CalendarCell(
          date: day,
          inMonth: true,
          dateStr:
              '$viewYear-${viewMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }
    final int remaining = 42 - cells.length;
    for (int day = 1; day <= remaining; day += 1) {
      final int month = viewMonth == 12 ? 1 : viewMonth + 1;
      final int year = viewMonth == 12 ? viewYear + 1 : viewYear;
      cells.add(
        _CalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }
    return cells;
  }

  Map<int, _ProgramScheduleStatus> _buildScheduleStatus() {
    final int daysInMonth = DateTime(viewYear, viewMonth + 1, 0).day;
    final Map<int, _ProgramScheduleStatus> result =
        <int, _ProgramScheduleStatus>{};
    for (int day = 1; day <= daysInMonth; day += 1) {
      final int dayOfWeek = DateTime(viewYear, viewMonth, day).weekday % 7;
      if (dayOfWeek == 0) continue;
      if (dayOfWeek == 6) {
        result[day] = const _ProgramScheduleStatus(
          count: 2,
          purposes: <String>['리듬', '스트레스'],
        );
      } else if (dayOfWeek == 2 || dayOfWeek == 4) {
        result[day] = const _ProgramScheduleStatus(
          count: 3,
          purposes: <String>['스트레스', '수면', '사회활동'],
        );
      } else {
        result[day] = const _ProgramScheduleStatus(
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
    return List<DateTime>.generate(
      7,
      (int index) => start.add(Duration(days: index)),
    );
  }

  int _weekNumber(DateTime date) {
    final DateTime first = DateTime(date.year, date.month, 1);
    final int firstDow = first.weekday % 7;
    return ((date.day + firstDow) / 7).ceil();
  }

  void _prevMonth() {
    setState(() {
      if (viewMonth == 1) {
        viewYear -= 1;
        viewMonth = 12;
      } else {
        viewMonth -= 1;
      }
    });
  }

  void _nextMonth() {
    setState(() {
      if (viewMonth == 12) {
        viewYear += 1;
        viewMonth = 1;
      } else {
        viewMonth += 1;
      }
    });
  }

  void _goToday() {
    setState(() {
      viewYear = _today.year;
      viewMonth = _today.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_CalendarCell> calendarDays = _buildCalendarDays();
    final Map<int, _ProgramScheduleStatus> scheduleStatus =
        _buildScheduleStatus();
    final List<DateTime> thisWeekDates = _thisWeekDates();
    final String todayStr = _dateStr(_today);
    final int totalSessions = scheduleStatus.values.fold<int>(
      0,
      (int sum, _ProgramScheduleStatus item) => sum + item.count,
    );
    final List<_AdminProgramItem> filtered = programs
        .where((_AdminProgramItem item) {
          if (search.isNotEmpty && !item.name.contains(search)) return false;
          if (purposeFilter != '전체' && item.purpose != purposeFilter) {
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
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    '프로그램 관리',
                    style: AppTypography.title16.copyWith(
                      color: const Color(0xFF111827),
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: <Widget>[
                            InkWell(
                              onTap: () =>
                                  setState(() => viewMode = 'calendar'),
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: viewMode == 'calendar'
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: viewMode == 'calendar'
                                      ? AppShadows.card
                                      : null,
                                ),
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  size: 15,
                                  color: viewMode == 'calendar'
                                      ? const Color(0xFF7C3AED)
                                      : const Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => setState(() => viewMode = 'list'),
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: viewMode == 'list'
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: viewMode == 'list'
                                      ? AppShadows.card
                                      : null,
                                ),
                                child: Icon(
                                  Icons.view_list_outlined,
                                  size: 15,
                                  color: viewMode == 'list'
                                      ? const Color(0xFF7C3AED)
                                      : const Color(0xFF9CA3AF),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (viewMode == 'calendar') ...<Widget>[
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 32,
                          child: TextButton(
                            onPressed: _goToday,
                            style: TextButton.styleFrom(
                              backgroundColor: const Color(
                                0xFF7C3AED,
                              ).withValues(alpha: 0.1),
                              foregroundColor: const Color(0xFF7C3AED),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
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
                ],
              ),
              const SizedBox(height: 2),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  viewMode == 'calendar'
                      ? '날짜를 선택하여 세션을 등록·관리하세요'
                      : '총 ${programs.length}개 프로그램',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (viewMode == 'calendar') ...<Widget>[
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
                        '$viewYear년 $viewMonth월',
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
              spacing: 12,
              runSpacing: 4,
              children: _purposeColors.entries
                  .map((MapEntry<String, Color> entry) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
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
                        int index,
                      ) {
                        final Color textColor = index == 0
                            ? const Color(0xFFDC2626)
                            : index == 6
                            ? const Color(0xFF2563EB)
                            : const Color(0xFF6B7280);
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              _dayHeaders[index],
                              textAlign: TextAlign.center,
                              style: AppTypography.body11.copyWith(
                                color: textColor,
                              ),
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
                          childAspectRatio: 0.78,
                        ),
                    itemBuilder: (BuildContext context, int index) {
                      final _CalendarCell cell = calendarDays[index];
                      final bool isToday = cell.dateStr == todayStr;
                      final _ProgramScheduleStatus? info = cell.inMonth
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
                                const SizedBox(height: 4),
                                if (cell.inMonth && info != null) ...<Widget>[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: info.purposes
                                        .take(3)
                                        .map((String purpose) {
                                          return Container(
                                            margin: const EdgeInsets.symmetric(
                                              horizontal: 1,
                                            ),
                                            width: 5,
                                            height: 5,
                                            decoration: BoxDecoration(
                                              color:
                                                  _purposeColors[purpose] ??
                                                  const Color(0xFF9CA3AF),
                                              shape: BoxShape.circle,
                                            ),
                                          );
                                        })
                                        .toList(growable: false),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${info.count}건',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ] else if (cell.inMonth) ...<Widget>[
                                  Container(
                                    width: 5,
                                    height: 5,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFE5E7EB),
                                      shape: BoxShape.circle,
                                    ),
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
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: thisWeekDates
                  .map((DateTime date) {
                    final String dayName = _dayHeaders[date.weekday % 7];
                    final bool isToday = _dateStr(date) == todayStr;
                    final _ProgramScheduleStatus? info = date.month == viewMonth
                        ? scheduleStatus[date.day]
                        : null;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        onTap: () => openDate(_dateStr(date)),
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
                                      .map((String purpose) {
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
                                                : _purposeColors[purpose] ??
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
                ),
                icon: const Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: Colors.white,
                ),
                label: const Text('오늘 일정 관리하기'),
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
                      const Icon(
                        Icons.search,
                        size: 14,
                        color: Color(0xFF9CA3AF),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: TextField(
                          onChanged: (String value) =>
                              setState(() => search = value),
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF111827),
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: '프로그램 검색',
                            hintStyle: AppTypography.body12.copyWith(
                              color: const Color(0xFF9CA3AF),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 32,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: _purposeTags
                        .map((String tag) {
                          final bool selected = purposeFilter == tag;
                          return Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: InkWell(
                              onTap: () => setState(() => purposeFilter = tag),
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
              children: filtered
                  .map((_AdminProgramItem item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: InkWell(
                        onTap: () => Navigator.pushNamed(
                          context,
                          '/admin/programs/detail?date=$todayStr',
                        ),
                        borderRadius: BorderRadius.circular(14),
                        child: Opacity(
                          opacity: item.active ? 1 : 0.5,
                          child: Container(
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
                                    Expanded(
                                      child: Text(
                                        item.name,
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
                                            _purposeColors[item.purpose] ??
                                            const Color(0xFF9CA3AF),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: Text(
                                        item.purpose,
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
                                    const Icon(
                                      Icons.schedule,
                                      size: 10,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      item.duration,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const Icon(
                                      Icons.place_outlined,
                                      size: 10,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      item.place,
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const Icon(
                                      Icons.group_outlined,
                                      size: 10,
                                      color: Color(0xFF6B7280),
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      '${item.capacity}명',
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      '담당: ${item.coordinator}',
                                      style: AppTypography.body10.copyWith(
                                        color: const Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: <Widget>[
                                    _opsBadge(
                                      item.active ? 'normal' : 'pending',
                                      label: item.active ? '활성' : '비활성',
                                      small: true,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        '난이도: ${item.difficulty} · 준비물: ${item.prep}',
                                        style: AppTypography.body10.copyWith(
                                          color: const Color(0xFF9CA3AF),
                                        ),
                                        overflow: TextOverflow.ellipsis,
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

class AdminProgramDetailUpgradeScreen extends StatelessWidget {
  const AdminProgramDetailUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(
          context,
          title: '프로그램 일정 상세',
          fallbackPath: '/admin/programs',
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('3/12(수) 일정', style: AppTypography.title15),
              const SizedBox(height: 8),
              ...<Map<String, String>>[
                <String, String>{
                  'time': '07:30',
                  'name': '아침 명상',
                  'status': 'completed',
                },
                <String, String>{
                  'time': '09:00',
                  'name': '숲길 걷기',
                  'status': 'in_progress',
                },
                <String, String>{
                  'time': '11:00',
                  'name': '치유 요가',
                  'status': 'scheduled',
                },
              ].map(
                (Map<String, String> row) => Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 46,
                        child: Text(
                          row['time']!,
                          style: AppTypography.body10.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(row['name']!, style: AppTypography.body12),
                      ),
                      _statusChip(row['status']!),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const LucideIcon(
                        reactName: 'Pencil',
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      label: const Text('수정'),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const LucideIcon(
                        reactName: 'Plus',
                        size: 14,
                        color: Color(0xFF0EA5E9),
                      ),
                      label: const Text('세션 추가'),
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

class AdminMenuUpgradeScreen extends StatefulWidget {
  const AdminMenuUpgradeScreen({super.key});

  @override
  State<AdminMenuUpgradeScreen> createState() => _AdminMenuUpgradeScreenState();
}

class _AdminMenuUpgradeScreenState extends State<AdminMenuUpgradeScreen> {
  late int viewYear;
  late int viewMonth;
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
    viewYear = _today.year;
    viewMonth = _today.month;
  }

  String _dateStr(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  List<_CalendarCell> _buildCalendarDays() {
    final int firstDay = DateTime(viewYear, viewMonth, 1).weekday % 7;
    final int daysInMonth = DateTime(viewYear, viewMonth + 1, 0).day;
    final int prevMonthDays = DateTime(viewYear, viewMonth, 0).day;
    final List<_CalendarCell> cells = <_CalendarCell>[];

    for (int i = firstDay - 1; i >= 0; i -= 1) {
      final int day = prevMonthDays - i;
      final int month = viewMonth == 1 ? 12 : viewMonth - 1;
      final int year = viewMonth == 1 ? viewYear - 1 : viewYear;
      cells.add(
        _CalendarCell(
          date: day,
          inMonth: false,
          dateStr:
              '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }
    for (int day = 1; day <= daysInMonth; day += 1) {
      cells.add(
        _CalendarCell(
          date: day,
          inMonth: true,
          dateStr:
              '$viewYear-${viewMonth.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
        ),
      );
    }
    final int remaining = 42 - cells.length;
    for (int day = 1; day <= remaining; day += 1) {
      final int month = viewMonth == 12 ? 1 : viewMonth + 1;
      final int year = viewMonth == 12 ? viewYear + 1 : viewYear;
      cells.add(
        _CalendarCell(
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
    final int daysInMonth = DateTime(viewYear, viewMonth + 1, 0).day;
    final Map<int, List<String>> result = <int, List<String>>{};
    for (int day = 1; day <= daysInMonth; day += 1) {
      final int dayOfWeek = DateTime(viewYear, viewMonth, day).weekday % 7;
      if (dayOfWeek == 0) continue;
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
    return List<DateTime>.generate(
      7,
      (int index) => start.add(Duration(days: index)),
    );
  }

  int _weekNumber(DateTime date) {
    final DateTime first = DateTime(date.year, date.month, 1);
    final int firstDow = first.weekday % 7;
    return ((date.day + firstDow) / 7).ceil();
  }

  void _prevMonth() {
    setState(() {
      if (viewMonth == 1) {
        viewYear -= 1;
        viewMonth = 12;
      } else {
        viewMonth -= 1;
      }
    });
  }

  void _nextMonth() {
    setState(() {
      if (viewMonth == 12) {
        viewYear += 1;
        viewMonth = 1;
      } else {
        viewMonth += 1;
      }
    });
  }

  void _goToday() {
    setState(() {
      viewYear = _today.year;
      viewMonth = _today.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<_CalendarCell> calendarDays = _buildCalendarDays();
    final Map<int, List<String>> menuStatus = _buildMenuStatus();
    final List<DateTime> thisWeekDates = _thisWeekDates();
    final String todayStr = _dateStr(_today);
    final int daysInMonth = DateTime(viewYear, viewMonth + 1, 0).day;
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
                        foregroundColor: const Color(0xFF7C3AED),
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
                      '$viewYear년 $viewMonth월',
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
                    mainAxisSize: MainAxisSize.min,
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
                      int index,
                    ) {
                      final Color textColor = index == 0
                          ? const Color(0xFFDC2626)
                          : index == 6
                          ? const Color(0xFF2563EB)
                          : const Color(0xFF6B7280);
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            _dayHeaders[index],
                            textAlign: TextAlign.center,
                            style: AppTypography.body11.copyWith(
                              color: textColor,
                            ),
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
                    final _CalendarCell cell = calendarDays[index];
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
                      (date.month == viewMonth &&
                          menuStatus.containsKey(date.day))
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
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () => openDate(todayStr),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C3AED),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(
                Icons.restaurant_menu,
                size: 18,
                color: Colors.white,
              ),
              label: const Text('오늘 식단 관리하기'),
            ),
          ),
        ),
      ],
    );
  }
}

class AdminMenuDetailUpgradeScreen extends StatelessWidget {
  const AdminMenuDetailUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '식단 상세', fallbackPath: '/admin/menu'),
        const SizedBox(height: 10),
        ...<Map<String, Object>>[
          <String, Object>{
            'meal': '아침',
            'name': '현미밥 · 된장국 · 나물 3종',
            'allergen': '대두',
          },
          <String, Object>{
            'meal': '점심',
            'name': '닭가슴살 샐러드 · 잡곡밥',
            'allergen': '',
          },
          <String, Object>{
            'meal': '저녁',
            'name': '생선구이 · 미역국 · 계절 과일',
            'allergen': '생선',
          },
        ].map((Map<String, Object> m) {
          final String allergen = m['allergen']! as String;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(m['meal']! as String, style: AppTypography.title15),
                  const SizedBox(height: 4),
                  Text(m['name']! as String, style: AppTypography.body12),
                  if (allergen.isNotEmpty)
                    Text(
                      '알레르기: $allergen',
                      style: AppTypography.body10.copyWith(
                        color: const Color(0xFFDC2626),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class AdminRoomsUpgradeScreen extends StatefulWidget {
  const AdminRoomsUpgradeScreen({super.key});

  @override
  State<AdminRoomsUpgradeScreen> createState() =>
      _AdminRoomsUpgradeScreenState();
}

class _AdminRoomsUpgradeScreenState extends State<AdminRoomsUpgradeScreen> {
  String filter = 'all';

  @override
  Widget build(BuildContext context) {
    final List<_AdminRoomRecord> rooms = _adminRoomRecords;
    final int assigned = rooms.fold<int>(
      0,
      (int prev, _AdminRoomRecord r) => prev + r.assigned,
    );
    final int capacity = rooms.fold<int>(
      0,
      (int prev, _AdminRoomRecord r) => prev + r.capacity,
    );
    final int emptyCount = rooms
        .where((_AdminRoomRecord r) => r.isEmpty)
        .length;
    final int fullCount = rooms.where((_AdminRoomRecord r) => r.isFull).length;

    final List<_AdminRoomRecord> filtered = rooms
        .where((_AdminRoomRecord r) {
          if (filter == 'assigned') return !r.isEmpty;
          if (filter == 'empty') return r.isEmpty;
          return true;
        })
        .toList(growable: false);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('숙소 관리', style: AppTypography.h2),
                  const Spacer(),
                  InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: <Color>[Color(0xFF7C3AED), Color(0xFF6D28D9)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: <Widget>[
                          const Icon(Icons.add, size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                          Text(
                            '방 추가',
                            style: AppTypography.body12.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _adminRoomStatCard(
                      value: '$assigned/$capacity',
                      label: '점유율',
                      valueColor: const Color(0xFF7C3AED),
                      background: const Color(0xFFF3E8FF),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminRoomStatCard(
                      value: '$emptyCount',
                      label: '빈 방',
                      valueColor: const Color(0xFF0F766E),
                      background: const Color(0xFFE6F5EF),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminRoomStatCard(
                      value: '$fullCount',
                      label: '만실',
                      valueColor: const Color(0xFFDC2626),
                      background: const Color(0xFFFEF2F2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children:
                    <Map<String, String>>[
                          <String, String>{'k': 'all', 'l': '전체'},
                          <String, String>{'k': 'assigned', 'l': '배정됨'},
                          <String, String>{'k': 'empty', 'l': '빈자리'},
                        ]
                        .map((Map<String, String> item) {
                          final bool selected = filter == item['k'];
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: InkWell(
                                onTap: () =>
                                    setState(() => filter = item['k']!),
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  height: 36,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    gradient: selected
                                        ? const LinearGradient(
                                            colors: <Color>[
                                              Color(0xFF7C3AED),
                                              Color(0xFF6D28D9),
                                            ],
                                          )
                                        : null,
                                    color: selected
                                        ? null
                                        : const Color(0xFFF3F4F6),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: selected
                                          ? const Color(0xFF7C3AED)
                                          : const Color(0xFFD1D5DB),
                                    ),
                                  ),
                                  child: Text(
                                    item['l']!,
                                    style: AppTypography.body12.copyWith(
                                      color: selected
                                          ? Colors.white
                                          : const Color(0xFF6B7280),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        })
                        .toList(growable: false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          itemCount: filtered.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.22,
          ),
          itemBuilder: (BuildContext context, int index) {
            final _AdminRoomRecord room = filtered[index];
            final Widget card = Container(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: room.isEmpty ? null : AppShadows.card,
                border: room.isEmpty
                    ? Border.all(color: const Color(0xFFE5E7EB))
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(room.label, style: AppTypography.title15),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: room.isFull
                              ? const Color(0xFFFEE2E2)
                              : room.isEmpty
                              ? const Color(0xFFE5E7EB)
                              : const Color(0xFFD1FAE5),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          room.occupancyText,
                          style: AppTypography.body10.copyWith(
                            color: room.isFull
                                ? const Color(0xFFDC2626)
                                : room.isEmpty
                                ? const Color(0xFF9CA3AF)
                                : const Color(0xFF0F766E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (room.occupants.isEmpty)
                    Text(
                      '빈 방',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF9CA3AF),
                      ),
                    )
                  else
                    Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: room.occupants
                          .map(
                            (String name) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E8FF),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                name,
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF7C3AED),
                                ),
                              ),
                            ),
                          )
                          .toList(growable: false),
                    ),
                  const Spacer(),
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: room.ratio,
                      child: Container(
                        decoration: BoxDecoration(
                          color: room.isFull
                              ? const Color(0xFFEF4444)
                              : room.isEmpty
                              ? Colors.transparent
                              : const Color(0xFF7C3AED),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );

            return InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, '/admin/rooms/${room.id}'),
              borderRadius: BorderRadius.circular(14),
              child: room.isEmpty
                  ? CustomPaint(
                      painter: const _CoordDashedRoundRectPainter(
                        color: Color(0xFFD1D5DB),
                        radius: 14,
                      ),
                      child: card,
                    )
                  : card,
            );
          },
        ),
      ],
    );
  }
}

class AdminRoomDetailUpgradeScreen extends StatelessWidget {
  const AdminRoomDetailUpgradeScreen({super.key, required this.roomId});

  final String roomId;

  @override
  Widget build(BuildContext context) {
    final _AdminRoomRecord room =
        _adminRoomById(roomId) ?? _adminRoomRecords[1];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(
          context,
          title: '${room.building} ${room.roomNo}호',
          fallbackPath: '/admin/rooms',
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('방 정보', style: AppTypography.title15),
                  const Spacer(),
                  Text(
                    '${room.assigned}/${room.capacity}명',
                    style: AppTypography.body13.copyWith(
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _adminRoomInfoRow('건물', room.building),
              _adminRoomInfoRow('층', room.floor),
              _adminRoomInfoRow('호', '${room.roomNo}호'),
              _adminRoomInfoRow('수용 인원', '${room.capacity}명', isLast: true),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('배정 현황', style: AppTypography.title15),
              const SizedBox(height: 10),
              ...room.occupants.map(
                (String name) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF3E8FF),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            name.substring(0, 1),
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF7C3AED),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(name, style: AppTypography.body13)),
                      Text(
                        '이동',
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFF0EA5E9),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '퇴실',
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              CustomPaint(
                painter: const _CoordDashedRoundRectPainter(
                  color: Color(0xFF8B5CF6),
                  radius: 10,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Icon(
                          Icons.add,
                          size: 14,
                          color: Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '참가자 배정',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF7C3AED),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: <Color>[Color(0xFF7C3AED), Color(0xFF6D28D9)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Icon(
                        Icons.edit_outlined,
                        size: 15,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '수정',
                        style: AppTypography.title15.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 56,
              height: 48,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFEF4444)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  size: 18,
                  color: Color(0xFFEF4444),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AdminRoomRecord {
  const _AdminRoomRecord({
    required this.id,
    required this.building,
    required this.floor,
    required this.roomNo,
    required this.capacity,
    required this.occupants,
  });

  final String id;
  final String building;
  final String floor;
  final String roomNo;
  final int capacity;
  final List<String> occupants;

  int get assigned => occupants.length;
  bool get isEmpty => assigned == 0;
  bool get isFull => assigned >= capacity;
  double get ratio => capacity == 0 ? 0 : (assigned / capacity).clamp(0, 1);
  String get label => '$building $roomNo';
  String get occupancyText => '$assigned/$capacity';
}

const List<_AdminRoomRecord> _adminRoomRecords = <_AdminRoomRecord>[
  _AdminRoomRecord(
    id: '1-201',
    building: '1동',
    floor: '2층',
    roomNo: '201',
    capacity: 2,
    occupants: <String>['김영숙', '최미경'],
  ),
  _AdminRoomRecord(
    id: '1-202',
    building: '1동',
    floor: '2층',
    roomNo: '202',
    capacity: 2,
    occupants: <String>['박순자'],
  ),
  _AdminRoomRecord(
    id: '1-203',
    building: '1동',
    floor: '2층',
    roomNo: '203',
    capacity: 2,
    occupants: <String>['한순애', '송미란'],
  ),
  _AdminRoomRecord(
    id: '2-101',
    building: '2동',
    floor: '1층',
    roomNo: '101',
    capacity: 3,
    occupants: <String>['이정호', '정상철'],
  ),
  _AdminRoomRecord(
    id: '2-102',
    building: '2동',
    floor: '1층',
    roomNo: '102',
    capacity: 3,
    occupants: <String>['오재석'],
  ),
  _AdminRoomRecord(
    id: '2-103',
    building: '2동',
    floor: '1층',
    roomNo: '103',
    capacity: 3,
    occupants: <String>[],
  ),
  _AdminRoomRecord(
    id: '3-101',
    building: '3동',
    floor: '1층',
    roomNo: '101',
    capacity: 2,
    occupants: <String>[],
  ),
];

_AdminRoomRecord? _adminRoomById(String roomId) {
  for (final _AdminRoomRecord room in _adminRoomRecords) {
    if (room.id == roomId) return room;
  }
  return null;
}

Widget _adminRoomStatCard({
  required String value,
  required String label,
  required Color valueColor,
  required Color background,
}) {
  return Container(
    height: 86,
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          value,
          style: AppTypography.h2.copyWith(color: valueColor, fontSize: 28),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.body11.copyWith(color: const Color(0xFF6B7280)),
        ),
      ],
    ),
  );
}

Widget _adminRoomInfoRow(String label, String value, {bool isLast = false}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      border: isLast
          ? null
          : const Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
    ),
    child: Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: AppTypography.body12.copyWith(
              color: const Color(0xFF6B7280),
            ),
          ),
        ),
        Text(value, style: AppTypography.body13),
      ],
    ),
  );
}

class AdminMoreUpgradeScreen extends StatelessWidget {
  const AdminMoreUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_QuickRoute> routes = <_QuickRoute>[
      _QuickRoute(
        '예약·결제',
        'CreditCard',
        '/admin/bookings',
        const Color(0xFF059669),
      ),
      _QuickRoute(
        '데이터 통계',
        'Database',
        '/admin/data-stats',
        const Color(0xFFDC2626),
      ),
      _QuickRoute(
        '체크리포트 검토',
        'FileText',
        '/admin/check-review',
        const Color(0xFF0EA5E9),
      ),
      _QuickRoute(
        '운영 대시보드',
        'BarChart3',
        '/admin/analytics',
        const Color(0xFF7C3AED),
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _subPageHeader(context, title: '더보기', fallbackPath: '/admin'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: routes
              .map((_QuickRoute q) {
                return InkWell(
                  onTap: () => Navigator.pushNamed(context, q.path),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: AppShadows.card,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        LucideIcon(reactName: q.icon, size: 18, color: q.color),
                        const SizedBox(height: 6),
                        Text(q.label, style: AppTypography.body11),
                      ],
                    ),
                  ),
                );
              })
              .toList(growable: false),
        ),
      ],
    );
  }
}

class AdminBookingsUpgradeScreen extends StatefulWidget {
  const AdminBookingsUpgradeScreen({super.key});

  @override
  State<AdminBookingsUpgradeScreen> createState() =>
      _AdminBookingsUpgradeScreenState();
}

class _AdminBookingsUpgradeScreenState
    extends State<AdminBookingsUpgradeScreen> {
  String tab = 'all';
  String query = '';

  static const List<_AdminBookingItem> _bookings = <_AdminBookingItem>[
    _AdminBookingItem(
      id: 'b1',
      initial: '김',
      name: '김영숙',
      program: '3월 치유캠프',
      range: '03.10~03.17',
      amount: 890000,
      paidAt: '02.28',
      status: 'in_progress',
      autoCreated: true,
    ),
    _AdminBookingItem(
      id: 'b2',
      initial: '박',
      name: '박순자',
      program: '3월 치유캠프',
      range: '03.10~03.17',
      amount: 890000,
      paidAt: '03.01',
      status: 'in_progress',
      autoCreated: true,
    ),
    _AdminBookingItem(
      id: 'b3',
      initial: '이',
      name: '이정희',
      program: '3월 치유캠프',
      range: '03.10~03.17',
      amount: 890000,
      paidAt: '03.02',
      status: 'scheduled',
      autoCreated: true,
    ),
    _AdminBookingItem(
      id: 'b4',
      initial: '정',
      name: '정수진',
      program: '4월 봄맞이 캠프',
      range: '04.07~04.14',
      amount: 950000,
      paidAt: '03.01',
      status: 'paid',
      autoCreated: false,
    ),
    _AdminBookingItem(
      id: 'b5',
      initial: '오',
      name: '오재석',
      program: '해양 치유 3기',
      range: '03.20~03.27',
      amount: 1100000,
      paidAt: '-',
      status: 'pending',
      autoCreated: false,
    ),
    _AdminBookingItem(
      id: 'b6',
      initial: '최',
      name: '최미경',
      program: '꽃길 힐링 프로그램',
      range: '04.15~04.22',
      amount: 780000,
      paidAt: '03.04',
      status: 'completed',
      autoCreated: true,
    ),
    _AdminBookingItem(
      id: 'b7',
      initial: '한',
      name: '한순애',
      program: '편백숲 명상캠프',
      range: '03.24~03.30',
      amount: 700000,
      paidAt: '-',
      status: 'canceled',
      autoCreated: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final String keyword = query.trim();
    final List<_AdminBookingItem> filtered = _bookings
        .where((_AdminBookingItem b) {
          final bool queryMatch =
              keyword.isEmpty ||
              b.name.contains(keyword) ||
              b.program.contains(keyword);
          if (!queryMatch) return false;
          switch (tab) {
            case 'pending':
              return b.status == 'pending';
            case 'paid':
              return b.status == 'paid';
            case 'in_progress':
              return b.status == 'in_progress';
            case 'completed':
              return b.status == 'completed';
            case 'cancel':
              return b.status == 'canceled';
            default:
              return true;
          }
        })
        .toList(growable: false);

    final int paidCount = _bookings.where((_AdminBookingItem b) {
      return b.status == 'paid' ||
          b.status == 'in_progress' ||
          b.status == 'scheduled' ||
          b.status == 'completed';
    }).length;
    final int sales = _bookings.fold<int>(0, (int prev, _AdminBookingItem b) {
      if (b.status == 'pending' || b.status == 'canceled') return prev;
      return prev + b.amount;
    });

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _adminMorePageHeader(
          context,
          title: '예약 · 결제 관리',
          fallbackPath: '/admin/more',
          trailing: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(10),
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: <Widget>[
                  const LucideIcon(
                    reactName: 'Download',
                    size: 13,
                    color: Color(0xFF4B5563),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '내보내기',
                    style: AppTypography.body11.copyWith(
                      color: const Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '총 예약',
                      value: '${_bookings.length}건',
                      color: const Color(0xFF7C3AED),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '결제 완료',
                      value: '$paidCount건',
                      color: const Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '총 매출',
                      value: '₩${(sales / 10000).toStringAsFixed(0)}만',
                      color: const Color(0xFF0EA5E9),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: AppShadows.card,
                ),
                child: Row(
                  children: <Widget>[
                    const LucideIcon(
                      reactName: 'Search',
                      size: 15,
                      color: Color(0xFF9CA3AF),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        onChanged: (String value) =>
                            setState(() => query = value),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          hintText: '참가자명 또는 프로그램 검색',
                          hintStyle: AppTypography.body12.copyWith(
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                        style: AppTypography.body12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 34,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:
                      <Map<String, String>>[
                            <String, String>{'k': 'all', 'l': '전체'},
                            <String, String>{'k': 'pending', 'l': '결제대기'},
                            <String, String>{'k': 'paid', 'l': '결제완료'},
                            <String, String>{'k': 'in_progress', 'l': '진행중'},
                            <String, String>{'k': 'completed', 'l': '완료'},
                            <String, String>{'k': 'cancel', 'l': '취소/환불'},
                          ]
                          .map((Map<String, String> item) {
                            final bool selected = tab == item['k'];
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: InkWell(
                                onTap: () => setState(() => tab = item['k']!),
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? const Color(0xFF7C3AED)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: selected
                                          ? const Color(0xFF111827)
                                          : const Color(0xFFD1D5DB),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    item['l']!,
                                    style: AppTypography.body11.copyWith(
                                      color: selected
                                          ? Colors.white
                                          : const Color(0xFF4B5563),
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
              ...filtered.map((_AdminBookingItem b) {
                final ({String label, Color bg, Color fg, String icon}) status =
                    _adminBookingStatusMeta(b.status);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _AppCard(
                    child: Column(
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF3E8FF),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                b.initial,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF7C3AED),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(b.name, style: AppTypography.title15),
                                  Text(
                                    b.program,
                                    style: AppTypography.body11.copyWith(
                                      color: const Color(0xFF6B7280),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: status.bg,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Row(
                                children: <Widget>[
                                  LucideIcon(
                                    reactName: status.icon,
                                    size: 11,
                                    color: status.fg,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    status.label,
                                    style: AppTypography.body10.copyWith(
                                      color: status.fg,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(height: 1, color: Color(0xFFEEF1F4)),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                b.range,
                                style: AppTypography.body11.copyWith(
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                '₩${_price(b.amount)}',
                                textAlign: TextAlign.center,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                '결제일: ${b.paidAt}',
                                textAlign: TextAlign.right,
                                style: AppTypography.body11.copyWith(
                                  color: const Color(0xFF6B7280),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (b.autoCreated) ...<Widget>[
                          const SizedBox(height: 4),
                          Row(
                            children: <Widget>[
                              const LucideIcon(
                                reactName: 'CheckCircle2',
                                size: 12,
                                color: Color(0xFF1B7A4B),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '참여 자동 생성 완료',
                                style: AppTypography.body10.copyWith(
                                  color: const Color(0xFF1B7A4B),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class AdminDataStatsUpgradeScreen extends StatefulWidget {
  const AdminDataStatsUpgradeScreen({super.key});

  @override
  State<AdminDataStatsUpgradeScreen> createState() =>
      _AdminDataStatsUpgradeScreenState();
}

class _AdminDataStatsUpgradeScreenState
    extends State<AdminDataStatsUpgradeScreen> {
  String tab = 'collection';

  @override
  Widget build(BuildContext context) {
    const List<_AdminCollectionMetric> metrics = <_AdminCollectionMetric>[
      _AdminCollectionMetric(label: '스트레스', value: 29, total: 32),
      _AdminCollectionMetric(label: '수면', value: 28, total: 32),
      _AdminCollectionMetric(label: '자율신경', value: 27, total: 32),
      _AdminCollectionMetric(label: '인지', value: 25, total: 32),
      _AdminCollectionMetric(label: '위치', value: 23, total: 32),
    ];
    const List<_AdminMissingEntry> missing = <_AdminMissingEntry>[
      _AdminMissingEntry(name: '김영숙', missing: '수면 체크 누락', group: 'A조'),
      _AdminMissingEntry(name: '오재석', missing: '위치 동기화 지연', group: 'C조'),
      _AdminMissingEntry(name: '박순자', missing: '스트레스 측정 누락', group: 'A조'),
      _AdminMissingEntry(name: '이정희', missing: '인지 체크 누락', group: 'B조'),
    ];

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _adminMorePageHeader(
          context,
          title: '데이터 수집 통계',
          fallbackPath: '/admin/more',
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '오늘 수집률',
                      value: '83%',
                      color: const Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '누락자',
                      value: '4명',
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _adminMoreSummaryCard(
                      label: '참가자',
                      value: '32명',
                      color: const Color(0xFF7C3AED),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children:
                      <Map<String, String>>[
                            <String, String>{'k': 'collection', 'l': '수집 현황'},
                            <String, String>{'k': 'missing', 'l': '누락자 (4)'},
                          ]
                          .map((Map<String, String> item) {
                            final bool selected = tab == item['k'];
                            return Expanded(
                              child: InkWell(
                                onTap: () => setState(() => tab = item['k']!),
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  height: 34,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? Colors.white
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                    border: selected
                                        ? Border.all(
                                            color: const Color(0xFFD1D5DB),
                                          )
                                        : null,
                                  ),
                                  child: Text(
                                    item['l']!,
                                    style: AppTypography.body12.copyWith(
                                      color: const Color(0xFF374151),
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
              if (tab == 'collection') ...<Widget>[
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('측정 항목별 수집률', style: AppTypography.title15),
                      const SizedBox(height: 10),
                      ...metrics.map((_AdminCollectionMetric m) {
                        final bool warning = m.percent < 80;
                        final Color color = warning
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFF1B7A4B);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Column(
                            children: <Widget>[
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: Text(
                                      m.label,
                                      style: AppTypography.body12.copyWith(
                                        color: const Color(0xFF374151),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${m.value}/${m.total} (${m.percent}%)',
                                    style: AppTypography.body12.copyWith(
                                      color: color,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Container(
                                height: 6,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE5E7EB),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: m.percent / 100,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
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
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('이번 주 수집률 추이', style: AppTypography.title15),
                      const SizedBox(height: 10),
                      const SizedBox(
                        height: 130,
                        child: _AdminDataWeeklyBars(
                          labels: <String>['월', '화', '수', '목', '금', '토', '일'],
                          values: <double>[84, 89, 86, 79, 88, 72, 58],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _AppCard(
                  child: Row(
                    children: <Widget>[
                      const LucideIcon(
                        reactName: 'MapPin',
                        size: 14,
                        color: Color(0xFF6B7280),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '위치 동기화 현황\n연결: 28/32 · 오늘 동기화: 23/28',
                          style: AppTypography.body12.copyWith(
                            color: const Color(0xFF4B5563),
                          ),
                        ),
                      ),
                      Text(
                        '마감 갱신: 14:30',
                        style: AppTypography.body11.copyWith(
                          color: const Color(0xFF9CA3AF),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...<Widget>[
                ...missing.map(
                  (_AdminMissingEntry entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _AppCard(
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFEF2F2),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.error_outline,
                                size: 16,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(entry.name, style: AppTypography.title15),
                                Text(
                                  '${entry.group} · ${entry.missing}',
                                  style: AppTypography.body12.copyWith(
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '요청',
                            style: AppTypography.body12.copyWith(
                              color: const Color(0xFF7C3AED),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class AdminCheckReviewUpgradeScreen extends StatefulWidget {
  const AdminCheckReviewUpgradeScreen({super.key});

  @override
  State<AdminCheckReviewUpgradeScreen> createState() =>
      _AdminCheckReviewUpgradeScreenState();
}

class _AdminCheckReviewUpgradeScreenState
    extends State<AdminCheckReviewUpgradeScreen> {
  String filter = 'all';
  _AdminReviewReport? selectedReport;

  final List<_AdminReviewReport> reports = <_AdminReviewReport>[
    _AdminReviewReport(
      id: 'r1',
      type: '오전',
      date: '03.02',
      coordinator: '이코디',
      status: 'submitted',
      summary: '전원 건강 양호. 김영숙님 수면 점수 다소 낮음. 특이사항 없음.',
      issueCount: 1,
    ),
    _AdminReviewReport(
      id: 'r2',
      type: '저녁',
      date: '03.01',
      coordinator: '이코디',
      status: 'submitted',
      summary: '프로그램 참여율 92%. 박순자님 경미한 두통 호소. 이정희님 프로그램 불참(개인사유).',
      issueCount: 2,
    ),
    _AdminReviewReport(
      id: 'r3',
      type: '일일요약',
      date: '03.01',
      coordinator: '이코디',
      status: 'completed',
      summary: '전반적 안정. 수면 평균 6.2시간. 스트레스 지수 평균 보통. 프로그램 참여율 88%.',
      issueCount: 0,
    ),
    _AdminReviewReport(
      id: 'r4',
      type: '오전',
      date: '03.01',
      coordinator: '박코디',
      status: 'completed',
      summary: 'C조 전원 정상. 측정 완료율 100%.',
      issueCount: 0,
    ),
    _AdminReviewReport(
      id: 'r5',
      type: '저녁',
      date: '02.28',
      coordinator: '이코디',
      status: 'rejected',
      summary: '오늘 특이사항 없음.',
      issueCount: 0,
      rejectReason: '참가자별 상태 기록이 누락되었습니다. 보완 후 재제출해주세요.',
    ),
    _AdminReviewReport(
      id: 'r6',
      type: '일일요약',
      date: '02.28',
      coordinator: '이코디',
      status: 'completed',
      summary: '전반적 안정 유지. 주의대상 0명.',
      issueCount: 0,
    ),
  ];

  int get pendingCount =>
      reports.where((_AdminReviewReport r) => r.status == 'submitted').length;

  List<_AdminReviewReport> get filteredReports {
    return reports
        .where((_AdminReviewReport r) => filter == 'all' || r.status == filter)
        .toList(growable: false);
  }

  _AdminReviewStatusData _statusData(String status) {
    switch (status) {
      case 'submitted':
        return const _AdminReviewStatusData(
          label: '제출됨',
          bg: Color(0xFFE0F2FE),
          color: Color(0xFF0EA5E9),
          icon: 'ArrowUpRight',
        );
      case 'rejected':
        return const _AdminReviewStatusData(
          label: '반려',
          bg: Color(0xFFFEF2F2),
          color: Color(0xFFDC2626),
          icon: 'X',
        );
      case 'completed':
      default:
        return const _AdminReviewStatusData(
          label: '완료',
          bg: Color(0xFFE8F5EE),
          color: Color(0xFF1B7A4B),
          icon: 'CheckCircle2',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (selectedReport != null) {
      final _AdminReviewReport report = selectedReport!;
      final _AdminReviewStatusData statusData = _statusData(report.status);
      return ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          _adminMorePageHeader(
            context,
            title: '리포트 상세',
            fallbackPath: '/admin/check-review',
            onBack: () => setState(() => selectedReport = null),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: statusData.bg,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                statusData.label,
                style: AppTypography.body10.copyWith(color: statusData.color),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              children: <Widget>[
                _AppCard(
                  child: Column(
                    children: <Widget>[
                      _infoRow('유형', '${report.type} 체크'),
                      _infoRow('날짜', report.date),
                      _infoRow('제출자', report.coordinator),
                      _infoRow('이슈', '${report.issueCount}건'),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '요약 내용',
                        style: AppTypography.body13.copyWith(
                          color: const Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        report.summary,
                        style: AppTypography.body12.copyWith(
                          color: const Color(0xFF374151),
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
                if (report.rejectReason != null &&
                    report.rejectReason!.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            const LucideIcon(
                              reactName: 'X',
                              size: 14,
                              color: Color(0xFFDC2626),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '반려 사유',
                              style: AppTypography.body12.copyWith(
                                color: const Color(0xFFDC2626),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          report.rejectReason!,
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF991B1B),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (report.status == 'submitted') ...<Widget>[
                  const SizedBox(height: 12),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () =>
                                setState(() => report.status = 'completed'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1B7A4B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'CheckCircle2',
                                  size: 15,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '완료 처리',
                                  style: AppTypography.body14.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton(
                            onPressed: () => setState(() {
                              report.status = 'rejected';
                              report.rejectReason =
                                  '참가자별 상태 기록이 누락되었습니다. 보완 후 재제출해주세요.';
                            }),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFDC2626)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                const LucideIcon(
                                  reactName: 'RefreshCw',
                                  size: 15,
                                  color: Color(0xFFDC2626),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '반려',
                                  style: AppTypography.body14.copyWith(
                                    color: const Color(0xFFDC2626),
                                  ),
                                ),
                              ],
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
        ],
      );
    }

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        _adminMorePageHeader(
          context,
          title: '체크리포트 검토',
          fallbackPath: '/admin/more',
          trailing: pendingCount > 0
              ? Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$pendingCount건 대기',
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFFDC2626),
                    ),
                  ),
                )
              : null,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: SizedBox(
            height: 32,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children:
                  <Map<String, String>>[
                        <String, String>{'key': 'all', 'label': '전체'},
                        <String, String>{
                          'key': 'submitted',
                          'label': '대기 ($pendingCount)',
                        },
                        <String, String>{'key': 'rejected', 'label': '반려'},
                        <String, String>{'key': 'completed', 'label': '완료'},
                      ]
                      .map((Map<String, String> item) {
                        final bool selected = filter == item['key'];
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: InkWell(
                            onTap: () => setState(() => filter = item['key']!),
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
                                item['label']!,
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
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: Column(
            children: filteredReports
                .map((_AdminReviewReport report) {
                  final _AdminReviewStatusData statusData = _statusData(
                    report.status,
                  );
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () => setState(() => selectedReport = report),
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
                                LucideIcon(
                                  reactName: statusData.icon,
                                  size: 14,
                                  color: statusData.color,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    '${report.date} · ${report.type} 체크',
                                    style: AppTypography.body14.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: statusData.bg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    statusData.label,
                                    style: AppTypography.body10.copyWith(
                                      color: statusData.color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              report.summary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.body11.copyWith(
                                color: const Color(0xFF6B7280),
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: <Widget>[
                                Text(
                                  '제출: ${report.coordinator}',
                                  style: AppTypography.body10.copyWith(
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                ),
                                const Spacer(),
                                if (report.issueCount > 0)
                                  Text(
                                    '이슈 ${report.issueCount}건',
                                    style: AppTypography.body10.copyWith(
                                      color: const Color(0xFFF59E0B),
                                    ),
                                  ),
                              ],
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
      ],
    );
  }
}

Widget _adminMorePageHeader(
  BuildContext context, {
  required String title,
  required String fallbackPath,
  Widget? trailing,
  VoidCallback? onBack,
}) {
  return Container(
    height: 56,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: Color(0xFFEEF1F4))),
    ),
    child: Row(
      children: <Widget>[
        InkWell(
          onTap:
              onBack ??
              () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushNamed(context, fallbackPath);
                }
              },
          borderRadius: BorderRadius.circular(18),
          child: const SizedBox(
            width: 36,
            height: 36,
            child: Center(
              child: LucideIcon(
                reactName: 'ArrowLeft',
                size: 18,
                color: Color(0xFF374151),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(title, style: AppTypography.h2)),
        if (trailing case final Widget trailingWidget) trailingWidget,
      ],
    ),
  );
}

Widget _adminMoreSummaryCard({
  required String label,
  required String value,
  required Color color,
}) {
  return Container(
    height: 84,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: AppShadows.card,
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          label,
          style: AppTypography.body11.copyWith(color: const Color(0xFF6B7280)),
        ),
        const SizedBox(height: 3),
        Text(value, style: AppTypography.h2.copyWith(color: color)),
      ],
    ),
  );
}

class _AdminBookingItem {
  const _AdminBookingItem({
    required this.id,
    required this.initial,
    required this.name,
    required this.program,
    required this.range,
    required this.amount,
    required this.paidAt,
    required this.status,
    required this.autoCreated,
  });

  final String id;
  final String initial;
  final String name;
  final String program;
  final String range;
  final int amount;
  final String paidAt;
  final String status;
  final bool autoCreated;
}

({String label, Color bg, Color fg, String icon}) _adminBookingStatusMeta(
  String status,
) {
  switch (status) {
    case 'pending':
      return (
        label: '결제대기',
        bg: const Color(0xFFF3F4F6),
        fg: const Color(0xFF6B7280),
        icon: 'Clock',
      );
    case 'paid':
      return (
        label: '결제완료',
        bg: const Color(0xFFE0F2FE),
        fg: const Color(0xFF0EA5E9),
        icon: 'CreditCard',
      );
    case 'scheduled':
      return (
        label: '참여확정',
        bg: const Color(0xFFE8F5EE),
        fg: const Color(0xFF1B7A4B),
        icon: 'CheckCircle2',
      );
    case 'completed':
      return (
        label: '완료',
        bg: const Color(0xFFE8F5EE),
        fg: const Color(0xFF1B7A4B),
        icon: 'Check',
      );
    case 'canceled':
      return (
        label: '취소/환불',
        bg: const Color(0xFFFEF2F2),
        fg: const Color(0xFFDC2626),
        icon: 'X',
      );
    case 'in_progress':
    default:
      return (
        label: '진행중',
        bg: const Color(0xFFF3E8FF),
        fg: const Color(0xFF7C3AED),
        icon: 'Clock',
      );
  }
}

class _AdminCollectionMetric {
  const _AdminCollectionMetric({
    required this.label,
    required this.value,
    required this.total,
  });

  final String label;
  final int value;
  final int total;

  int get percent => total == 0 ? 0 : ((value / total) * 100).round();
}

class _AdminMissingEntry {
  const _AdminMissingEntry({
    required this.name,
    required this.missing,
    required this.group,
  });

  final String name;
  final String missing;
  final String group;
}

class _AdminDataWeeklyBars extends StatelessWidget {
  const _AdminDataWeeklyBars({required this.labels, required this.values});

  final List<String> labels;
  final List<double> values;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List<Widget>.generate(labels.length, (int i) {
        final double v = i < values.length ? values[i] : 0;
        final Color color = switch (i) {
          3 || 5 => const Color(0xFFF59E0B),
          6 => const Color(0xFFDC2626),
          _ => const Color(0xFF7C3AED),
        };
        final double h = 36 + (v * 0.55);
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            Container(
              width: 22,
              height: h.clamp(44, 92),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              labels[i],
              style: AppTypography.body10.copyWith(
                color: const Color(0xFF9CA3AF),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _AdminProgramItem {
  const _AdminProgramItem({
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

class _CalendarCell {
  const _CalendarCell({
    required this.date,
    required this.inMonth,
    required this.dateStr,
  });

  final int date;
  final bool inMonth;
  final String dateStr;
}

class _ProgramScheduleStatus {
  const _ProgramScheduleStatus({required this.count, required this.purposes});

  final int count;
  final List<String> purposes;
}

class _AdminReviewReport {
  _AdminReviewReport({
    required this.id,
    required this.type,
    required this.date,
    required this.coordinator,
    required this.status,
    required this.summary,
    required this.issueCount,
    this.rejectReason,
  });

  final String id;
  final String type;
  final String date;
  final String coordinator;
  String status;
  final String summary;
  final int issueCount;
  String? rejectReason;
}

class _AdminReviewStatusData {
  const _AdminReviewStatusData({
    required this.label,
    required this.bg,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color bg;
  final Color color;
  final String icon;
}

class AdminDashboardUpgradeScreen extends StatelessWidget {
  const AdminDashboardUpgradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  Row(
                    children: <Widget>[
                      _roleBadge('admin'),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/select-role'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          '모드 바꾸기',
                          style: AppTypography.body11.copyWith(
                            color: const Color(0xFF7C3AED),
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 36,
                    height: 36,
                    child: Stack(
                      children: const <Widget>[
                        Center(
                          child: LucideIcon(
                            reactName: 'Bell',
                            size: 20,
                            color: Color(0xFF374151),
                          ),
                        ),
                        Positioned(top: 6, right: 6, child: _RedDot()),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '운영 대시보드',
                  style: AppTypography.h2.copyWith(
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '봄맞이 치유캠프 · 3일차 · 2026.03.12(수)',
                  style: AppTypography.body12.copyWith(
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            children: <Widget>[
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children:
                    const <_RoleKpiData>[
                          _RoleKpiData(
                            label: '참가자',
                            value: '32명',
                            icon: 'Users',
                            color: Color(0xFF7C3AED),
                            background: Color(0xFFF3E8FF),
                          ),
                          _RoleKpiData(
                            label: '측정 완료율',
                            value: '91%',
                            icon: 'Activity',
                            color: Color(0xFF1B7A4B),
                            background: Color(0xFFE8F5EE),
                          ),
                          _RoleKpiData(
                            label: '주의/관리필요',
                            value: '8명',
                            icon: 'AlertTriangle',
                            color: Color(0xFFDC2626),
                            background: Color(0xFFFEF2F2),
                          ),
                          _RoleKpiData(
                            label: '프로그램 참여율',
                            value: '82%',
                            icon: 'BarChart3',
                            color: Color(0xFF0EA5E9),
                            background: Color(0xFFE0F2FE),
                          ),
                        ]
                        .map((_RoleKpiData data) => _roleKpiCard(data))
                        .toList(growable: false),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const LucideIcon(
                          reactName: 'FileText',
                          size: 14,
                          color: Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '코디네이터 리포트',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ...<Map<String, Object>>[
                      <String, Object>{
                        'name': '이코디',
                        'morning': 'completed',
                        'evening': 'draft',
                        'daily': 'pending',
                      },
                      <String, Object>{
                        'name': '박코디',
                        'morning': 'completed',
                        'evening': 'completed',
                        'daily': 'submitted',
                      },
                      <String, Object>{
                        'name': '김코디',
                        'morning': 'draft',
                        'evening': 'pending',
                        'daily': 'pending',
                      },
                    ].asMap().entries.map((
                      MapEntry<int, Map<String, Object>> entry,
                    ) {
                      final Map<String, Object> row = entry.value;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: entry.key == 0
                                  ? Colors.transparent
                                  : const Color(0xFFF3F4F6),
                            ),
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 52,
                              child: Text(
                                row['name']! as String,
                                style: AppTypography.body12.copyWith(
                                  color: const Color(0xFF374151),
                                ),
                              ),
                            ),
                            _opsBadge(row['morning']! as String, small: true),
                            const SizedBox(width: 6),
                            _opsBadge(row['evening']! as String, small: true),
                            const SizedBox(width: 6),
                            _opsBadge(row['daily']! as String, small: true),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '⚠ 김코디 오전 체크 미제출',
                        style: AppTypography.body10.copyWith(
                          color: const Color(0xFFDC2626),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '위험도 분포',
                      style: AppTypography.body14.copyWith(
                        color: const Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        const SizedBox(
                          width: 90,
                          height: 90,
                          child: _DonutChart(
                            values: <double>[24, 6, 2],
                            colors: <Color>[
                              Color(0xFF22C55E),
                              Color(0xFFF59E0B),
                              Color(0xFFEF4444),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            children: const <Widget>[
                              _DistributionRow(
                                color: Color(0xFF22C55E),
                                label: '정상',
                                value: '24명',
                              ),
                              _DistributionRow(
                                color: Color(0xFFF59E0B),
                                label: '주의',
                                value: '6명',
                              ),
                              _DistributionRow(
                                color: Color(0xFFEF4444),
                                label: '관리필요',
                                value: '2명',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children:
                    <Map<String, String>>[
                          <String, String>{
                            'icon': 'AlertTriangle',
                            'label': '이슈',
                            'value': '3건',
                            'sub': '2건 미처리',
                            'color': 'red',
                          },
                          <String, String>{
                            'icon': 'MessageSquare',
                            'label': '문의',
                            'value': '5건',
                            'sub': '1건 대기',
                            'color': 'orange',
                          },
                        ]
                        .map((Map<String, String> row) {
                          final bool red = row['color'] == 'red';
                          return InkWell(
                            onTap: () =>
                                Navigator.pushNamed(context, '/admin/more'),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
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
                                      LucideIcon(
                                        reactName: row['icon']!,
                                        size: 13,
                                        color: red
                                            ? const Color(0xFFDC2626)
                                            : const Color(0xFFF59E0B),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        row['label']!,
                                        style: AppTypography.body11.copyWith(
                                          color: const Color(0xFF9CA3AF),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    row['value']!,
                                    style: AppTypography.title16.copyWith(
                                      color: const Color(0xFF111827),
                                    ),
                                  ),
                                  Text(
                                    row['sub']!,
                                    style: AppTypography.body10.copyWith(
                                      color: red
                                          ? const Color(0xFFDC2626)
                                          : const Color(0xFFEA580C),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        })
                        .toList(growable: false),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '프로그램 참여율',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/admin/programs'),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            children: <Widget>[
                              Text(
                                '상세',
                                style: AppTypography.body11.copyWith(
                                  color: const Color(0xFF7C3AED),
                                ),
                              ),
                              const SizedBox(width: 2),
                              const LucideIcon(
                                reactName: 'ChevronRight',
                                size: 10,
                                color: Color(0xFF7C3AED),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const SizedBox(
                      height: 110,
                      child: _AdminParticipationChart(
                        labels: <String>['명상', '걷기', '요가', '요리', '대화'],
                        values: <double>[85, 72, 90, 65, 78],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.campaign_outlined,
                          size: 14,
                          color: Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '오늘 공지/변경',
                          style: AppTypography.body14.copyWith(
                            color: const Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '오후 요가 장소: 다목적실 → 명상실',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF374151),
                      ),
                    ),
                    const Divider(height: 18, color: Color(0xFFF3F4F6)),
                    Text(
                      '저녁 메뉴 변경: 된장찌개 → 닭가슴살 샐러드',
                      style: AppTypography.body12.copyWith(
                        color: const Color(0xFF374151),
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

class _DistributionRow extends StatelessWidget {
  const _DistributionRow({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: <Widget>[
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: AppTypography.body12.copyWith(
                color: const Color(0xFF374151),
              ),
            ),
          ),
          Text(
            value,
            style: AppTypography.body13.copyWith(
              color: const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaticFeatureUpgradeScreen extends StatelessWidget {
  const _StaticFeatureUpgradeScreen({required this.config});

  final _StaticFeatureConfig config;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: <Widget>[
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(config.title, style: AppTypography.h2),
              Text(
                config.subtitle,
                style: AppTypography.body12.copyWith(
                  color: AppColors.mutedForeground,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: config.stats
                    .map((_StatData s) => Expanded(child: _statCard(s)))
                    .toList(growable: false),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('핵심 포인트', style: AppTypography.title15),
              const SizedBox(height: 6),
              const _MiniBarTrend(
                values: <int>[72, 66, 78, 69, 74, 70],
                color: Color(0xFF0EA5E9),
              ),
              const SizedBox(height: 8),
              ...config.bullets.map(
                (String b) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Text(
                    '• $b',
                    style: AppTypography.body12.copyWith(
                      color: const Color(0xFF374151),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (config.actions.isNotEmpty) ...<Widget>[
          const SizedBox(height: 10),
          _AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('바로가기', style: AppTypography.title15),
                const SizedBox(height: 8),
                ...config.actions.map(
                  (_ActionData action) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, action.path),
                        child: Text(action.label),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

Widget _notFound(String text) {
  return Center(
    child: Text(
      text,
      style: AppTypography.body13.copyWith(color: AppColors.mutedForeground),
    ),
  );
}

class _AppCard extends StatelessWidget {
  const _AppCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadii.r16),
        boxShadow: AppShadows.card,
      ),
      child: child,
    );
  }
}

Widget _statCard(_StatData s) {
  final Color color = switch (s.tone) {
    _StatTone.success => const Color(0xFF1B7A4B),
    _StatTone.warning => const Color(0xFFF59E0B),
    _StatTone.danger => const Color(0xFFDC2626),
    _StatTone.info => const Color(0xFF0EA5E9),
  };
  final Color bg = color.withValues(alpha: 0.12);
  return Padding(
    padding: const EdgeInsets.only(right: 6),
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(s.label, style: AppTypography.body10.copyWith(color: color)),
          const SizedBox(height: 3),
          Text(s.value, style: AppTypography.title16.copyWith(color: color)),
        ],
      ),
    ),
  );
}

Widget _statusChip(String status) {
  late final Color bg;
  late final Color text;
  late final String label;

  switch (status) {
    case 'active':
    case 'in_progress':
      bg = const Color(0xFFE8F5EE);
      text = const Color(0xFF1B7A4B);
      label = '진행중';
      break;
    case 'upcoming':
    case 'scheduled':
      bg = const Color(0xFFE0F2FE);
      text = const Color(0xFF0EA5E9);
      label = '예정';
      break;
    case 'completed':
    case 'done':
      bg = const Color(0xFFF3F4F6);
      text = const Color(0xFF6B7280);
      label = '완료';
      break;
    case 'pending':
      bg = const Color(0xFFFEF2F2);
      text = const Color(0xFFDC2626);
      label = '대기';
      break;
    default:
      bg = const Color(0xFFF3F4F6);
      text = const Color(0xFF6B7280);
      label = status;
      break;
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(label, style: AppTypography.body10.copyWith(color: text)),
  );
}

Widget _roleBadge(String role) {
  final ({String label, Color bg, Color text}) data = switch (role) {
    'guardian' => (
      label: '보호자',
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
    ),
    'coordinator' => (
      label: '코디네이터',
      bg: const Color(0xFFE0F2FE),
      text: const Color(0xFF0EA5E9),
    ),
    'admin' => (
      label: '관리자',
      bg: const Color(0xFFF3E8FF),
      text: const Color(0xFF7C3AED),
    ),
    _ => (
      label: role,
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
    ),
  };
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: data.bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      data.label,
      style: AppTypography.body11.copyWith(color: data.text),
    ),
  );
}

Widget _statusBadge(String status, {bool small = false}) {
  final ({Color bg, Color text, String label}) data = switch (status) {
    'normal' => (
      bg: const Color(0xFFE8F5EE),
      text: const Color(0xFF1B7A4B),
      label: '정상',
    ),
    'caution' => (
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
      label: '주의',
    ),
    'danger' => (
      bg: const Color(0xFFFEF2F2),
      text: const Color(0xFFDC2626),
      label: '관리필요',
    ),
    _ => (
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
      label: '미측정',
    ),
  };
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: small ? 8 : 10,
      vertical: small ? 2 : 4,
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
          decoration: BoxDecoration(color: data.text, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          data.label,
          style: (small ? AppTypography.body10 : AppTypography.body11).copyWith(
            color: data.text,
          ),
        ),
      ],
    ),
  );
}

Widget _opsBadge(String status, {bool small = false, String? label}) {
  final ({Color bg, Color text, String label}) data = switch (status) {
    'scheduled' => (
      bg: const Color(0xFFE0F2FE),
      text: const Color(0xFF0EA5E9),
      label: '예정',
    ),
    'in_progress' => (
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
      label: '진행 중',
    ),
    'completed' => (
      bg: const Color(0xFFE8F5EE),
      text: const Color(0xFF1B7A4B),
      label: '완료',
    ),
    'normal' => (
      bg: const Color(0xFFE8F5EE),
      text: const Color(0xFF1B7A4B),
      label: '정상',
    ),
    'caution' => (
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
      label: '주의',
    ),
    'danger' => (
      bg: const Color(0xFFFEF2F2),
      text: const Color(0xFFDC2626),
      label: '관리필요',
    ),
    'missed' => (
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
      label: '측정누락',
    ),
    'draft' => (
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
      label: '초안',
    ),
    'submitted' => (
      bg: const Color(0xFFE0F2FE),
      text: const Color(0xFF0EA5E9),
      label: '제출',
    ),
    'pending' => (
      bg: const Color(0xFFFFF1E8),
      text: const Color(0xFFEA580C),
      label: '대기',
    ),
    _ => (
      bg: const Color(0xFFF3F4F6),
      text: const Color(0xFF6B7280),
      label: status,
    ),
  };
  final String text = label ?? data.label;
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: small ? 8 : 10,
      vertical: small ? 2 : 4,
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
          decoration: BoxDecoration(color: data.text, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: (small ? AppTypography.body10 : AppTypography.body11).copyWith(
            color: data.text,
          ),
        ),
      ],
    ),
  );
}

class _RoleKpiData {
  const _RoleKpiData({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.background,
  });

  final String label;
  final String value;
  final String icon;
  final Color color;
  final Color background;
}

Widget _roleKpiCard(_RoleKpiData data) {
  return Container(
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
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: data.background,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: LucideIcon(
                  reactName: data.icon,
                  size: 13,
                  color: data.color,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                data.label,
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          data.value,
          style: AppTypography.h2.copyWith(color: const Color(0xFF111827)),
        ),
      ],
    ),
  );
}

Widget _coordChecklistIcon({required bool done}) {
  final Color active = const Color(0xFF0EA5E9);
  final Color inactive = const Color(0xFFD1D5DB);
  return Container(
    width: 18,
    height: 18,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      border: Border.all(color: done ? active : inactive, width: 1.6),
      color: Colors.transparent,
    ),
    child: done
        ? const Center(
            child: LucideIcon(
              reactName: 'Check',
              size: 12,
              color: Color(0xFF0EA5E9),
            ),
          )
        : null,
  );
}

Widget _infoRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: <Widget>[
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: AppTypography.body11.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ),
        Expanded(child: Text(value, style: AppTypography.body12)),
      ],
    ),
  );
}

String _price(int value) {
  final String raw = value.toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < raw.length; i += 1) {
    final int reverseIndex = raw.length - i;
    buffer.write(raw[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write(',');
    }
  }
  return buffer.toString();
}

int _campDays(Program p) {
  final DateTime start = DateTime.parse(p.startDate);
  final DateTime end = DateTime.parse(p.endDate);
  return end.difference(start).inDays;
}

Village? villageById(String id) {
  for (final Village v in villages) {
    if (v.id == id) return v;
  }
  return null;
}

Program? programById(String id) {
  for (final Program p in programs) {
    if (p.id == id) return p;
  }
  return null;
}

class _MiniBarTrend extends StatelessWidget {
  const _MiniBarTrend({required this.values, required this.color});

  final List<int> values;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final int maxValue = values.isEmpty
        ? 1
        : values.reduce((int a, int b) => a > b ? a : b);
    return SizedBox(
      height: 88,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: values
            .map(
              (int v) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Container(
                    height: (v / maxValue) * 78,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _DualBarWeeklyChart extends StatelessWidget {
  const _DualBarWeeklyChart({
    required this.labels,
    required this.first,
    required this.second,
    required this.firstColor,
    required this.secondColor,
  });

  final List<String> labels;
  final List<double> first;
  final List<double> second;
  final Color firstColor;
  final Color secondColor;

  @override
  Widget build(BuildContext context) {
    final int count = <int>[
      labels.length,
      first.length,
      second.length,
    ].reduce((int a, int b) => a < b ? a : b);
    if (count == 0) return const SizedBox.shrink();
    double maxValue = 1;
    for (int i = 0; i < count; i += 1) {
      if (first[i] > maxValue) maxValue = first[i];
      if (second[i] > maxValue) maxValue = second[i];
    }
    const double chartHeight = 98;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double groupWidth = constraints.maxWidth / count;
        final double barWidth = ((groupWidth - 10) / 2)
            .clamp(8.0, 14.0)
            .toDouble();
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List<Widget>.generate(count, (int i) {
            return SizedBox(
              width: groupWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  SizedBox(
                    height: chartHeight,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          Container(
                            width: barWidth,
                            height: ((first[i] / maxValue) * chartHeight).clamp(
                              4,
                              chartHeight,
                            ),
                            decoration: BoxDecoration(
                              color: firstColor,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            width: barWidth,
                            height: ((second[i] / maxValue) * chartHeight)
                                .clamp(4, chartHeight),
                            decoration: BoxDecoration(
                              color: secondColor.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    labels[i],
                    style: AppTypography.body10.copyWith(
                      color: const Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}

class _DonutChart extends StatelessWidget {
  const _DonutChart({required this.values, required this.colors});

  final List<double> values;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DonutChartPainter(values: values, colors: colors),
      size: Size.infinite,
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  const _DonutChartPainter({required this.values, required this.colors});

  final List<double> values;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final double total = values.fold<double>(
      0,
      (double prev, double value) => prev + value,
    );
    if (total <= 0) return;
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = math.min(size.width, size.height) / 2 - 4;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);
    const double strokeWidth = 16;
    double startAngle = -math.pi / 2;
    for (int i = 0; i < values.length && i < colors.length; i += 1) {
      final double sweep = (values[i] / total) * math.pi * 2;
      final Paint paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweep - 0.04, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.colors != colors;
}

class _AdminParticipationChart extends StatelessWidget {
  const _AdminParticipationChart({required this.labels, required this.values});

  final List<String> labels;
  final List<double> values;

  @override
  Widget build(BuildContext context) {
    final int count = <int>[
      labels.length,
      values.length,
    ].reduce((int a, int b) => a < b ? a : b);
    double maxValue = 1;
    for (int i = 0; i < count; i += 1) {
      if (values[i] > maxValue) maxValue = values[i];
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List<Widget>.generate(count, (int i) {
        return Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Expanded(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: 18,
                    height: ((values[i] / maxValue) * 82).clamp(4, 82),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7C3AED).withValues(alpha: 0.7),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                labels[i],
                style: AppTypography.body10.copyWith(
                  color: const Color(0xFF9CA3AF),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot(this.text, this.color);

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: AppTypography.body10.copyWith(
              color: AppColors.mutedForeground,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleCardData {
  const _RoleCardData({
    required this.label,
    required this.description,
    required this.icon,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final String label;
  final String description;
  final String icon;
  final Color color;
  final Color background;
  final VoidCallback onTap;
}

class _ChecklistItem {
  _ChecklistItem({required this.id, required this.text, required this.done});

  final String id;
  final String text;
  bool done;
}

class _QuickRoute {
  const _QuickRoute(this.label, this.icon, this.path, this.color);

  final String label;
  final String icon;
  final String path;
  final Color color;
}

class _StaticFeatureConfig {
  const _StaticFeatureConfig({
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.stats,
    this.bullets = const <String>[],
    this.actions = const <_ActionData>[],
  });

  final String title;
  final String subtitle;
  final Color accent;
  final List<_StatData> stats;
  final List<String> bullets;
  final List<_ActionData> actions;
}

class _ActionData {
  const _ActionData({required this.label, required this.path});

  final String label;
  final String path;
}

enum _StatTone { success, warning, danger, info }

class _StatData {
  const _StatData({
    required this.label,
    required this.value,
    required this.tone,
  });

  final String label;
  final String value;
  final _StatTone tone;
}
