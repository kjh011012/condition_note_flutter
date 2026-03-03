enum RouteActionKind { navigate, dialog, sheet, toast, submit }

class RouteActionSpec {
  const RouteActionSpec({
    required this.label,
    required this.kind,
    this.targetPath,
  });

  final String label;
  final RouteActionKind kind;
  final String? targetPath;
}

class RouteFeatureSpec {
  const RouteFeatureSpec({
    required this.pathPattern,
    required this.title,
    required this.sourceComponent,
    required this.sourceFile,
    required this.stateKeys,
    required this.sections,
    required this.navigateTargets,
    required this.actions,
    this.hasInput = false,
    this.hasDialog = false,
    this.hasSheet = false,
    this.hasFormValidation = false,
    this.hasToast = false,
  });

  final String pathPattern;
  final String title;
  final String sourceComponent;
  final String sourceFile;
  final List<String> stateKeys;
  final List<String> sections;
  final List<String> navigateTargets;
  final List<RouteActionSpec> actions;
  final bool hasInput;
  final bool hasDialog;
  final bool hasSheet;
  final bool hasFormValidation;
  final bool hasToast;
}

const List<RouteFeatureSpec> routeCatalog = <RouteFeatureSpec>[
  RouteFeatureSpec(
    pathPattern: '/onboarding',
    title: '온보딩',
    sourceComponent: 'OnboardingPage',
    sourceFile: 'src/app/pages/onboarding/OnboardingPage.tsx',
    stateKeys: <String>[
      'step',
      'slideIndex',
      'selectedRole',
      'selectedGoal',
      'selectedTopics',
      'intensity',
      'notifications',
      'consents',
    ],
    sections: <String>['스플래시', '역할 선택', '관심사', '알림', '동의'],
    navigateTargets: <String>['/'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '다음',
        kind: RouteActionKind.submit,
        targetPath: '/',
      ),
      RouteActionSpec(label: '동의 상세', kind: RouteActionKind.dialog),
    ],
    hasInput: true,
    hasDialog: true,
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/',
    title: '홈',
    sourceComponent: 'HomeRouter',
    sourceFile: 'src/app/pages/home/HomeRouter.tsx',
    stateKeys: <String>['mode(participant|guardian|coordinator)'],
    sections: <String>['일상 홈', '보호자 홈', '코디네이터 홈'],
    navigateTargets: <String>['/daily/plan', '/check', '/report', '/more'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '오늘 계획',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/plan',
      ),
      RouteActionSpec(
        label: '체크 바로가기',
        kind: RouteActionKind.navigate,
        targetPath: '/check',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/camp',
    title: '캠프',
    sourceComponent: 'CampPage',
    sourceFile: 'src/app/pages/camp/CampPage.tsx',
    stateKeys: <String>[
      'topSegment',
      'activeSegment',
      'activeFilter',
      'showDetail',
      'showBooking',
    ],
    sections: <String>['캠프 목록', '세그먼트', '상세/예약'],
    navigateTargets: <String>['/camp/baseline', '/camp/measurement-gate'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '기준선 체크',
        kind: RouteActionKind.navigate,
        targetPath: '/camp/baseline',
      ),
      RouteActionSpec(
        label: '재측정 게이트',
        kind: RouteActionKind.navigate,
        targetPath: '/camp/measurement-gate',
      ),
      RouteActionSpec(label: '예약 모달', kind: RouteActionKind.sheet),
    ],
    hasInput: true,
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/check',
    title: '체크 허브',
    sourceComponent: 'CheckHub',
    sourceFile: 'src/app/pages/check/CheckHub.tsx',
    stateKeys: <String>['completed'],
    sections: <String>['오늘 체크 카드', '완료 상태'],
    navigateTargets: <String>[
      '/check/mind',
      '/check/stress',
      '/check/brain',
      '/check/play',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '마음 체크',
        kind: RouteActionKind.navigate,
        targetPath: '/check/mind',
      ),
      RouteActionSpec(
        label: '스트레스 결과',
        kind: RouteActionKind.navigate,
        targetPath: '/check/stress',
      ),
      RouteActionSpec(
        label: '두뇌 놀이',
        kind: RouteActionKind.navigate,
        targetPath: '/check/brain',
      ),
      RouteActionSpec(
        label: '놀이 체크',
        kind: RouteActionKind.navigate,
        targetPath: '/check/play',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/check/mind',
    title: '마음 체크',
    sourceComponent: 'MindCheck',
    sourceFile: 'src/app/pages/check/MindCheck.tsx',
    stateKeys: <String>[
      'step',
      'mood',
      'anxiety',
      'motivation',
      'safetyDialog',
    ],
    sections: <String>['슬라이더', '결과', '안전 확인'],
    navigateTargets: <String>['/check'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '결과 저장', kind: RouteActionKind.submit),
      RouteActionSpec(label: '안전 대화상자', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '허브로 이동',
        kind: RouteActionKind.navigate,
        targetPath: '/check',
      ),
    ],
    hasDialog: true,
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/check/stress',
    title: '스트레스 결과',
    sourceComponent: 'StressResult',
    sourceFile: 'src/app/pages/check/StressResult.tsx',
    stateKeys: <String>[
      'showExplain',
      'showQuality',
      'coldHands',
      'moved',
      'qualitySubmitted',
    ],
    sections: <String>['측정 결과', '설명 시트', '품질 체크'],
    navigateTargets: <String>['/check', '/daily/youtube-query', '/daily/plan'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '왜 추천되었나요', kind: RouteActionKind.sheet),
      RouteActionSpec(
        label: 'YouTube 추천으로',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
      RouteActionSpec(
        label: '오늘 계획으로',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/plan',
      ),
    ],
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/check/brain',
    title: '두뇌 놀이',
    sourceComponent: 'BrainCheck',
    sourceFile: 'src/app/pages/check/BrainCheck.tsx',
    stateKeys: <String>['step', 'showReferralDialog'],
    sections: <String>['허브', '세션', '연계 안내'],
    navigateTargets: <String>['/check', '/daily/plan', '/daily/youtube-query'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '연계 다이얼로그', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '추천으로 이동',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/check/play',
    title: '놀이 체크',
    sourceComponent: 'PlayCheck',
    sourceFile: 'src/app/pages/check/PlayCheck.tsx',
    stateKeys: <String>[
      'step',
      'memoryScore',
      'attentionScore',
      'flexScore',
      'consistScore',
      'moodScore',
      'energyScore',
    ],
    sections: <String>['소개', '점수 입력', '요약'],
    navigateTargets: <String>['/check', '/daily/youtube-query', '/daily/plan'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '점수 저장', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: 'YouTube 추천',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
    ],
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/check/sleep',
    title: '수면 상세',
    sourceComponent: 'SleepDetail',
    sourceFile: 'src/app/pages/check/SleepDetail.tsx',
    stateKeys: <String>[],
    sections: <String>['수면 지표 상세'],
    navigateTargets: <String>['/'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '홈으로',
        kind: RouteActionKind.navigate,
        targetPath: '/',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/check/recommend',
    title: '오늘의 추천',
    sourceComponent: 'TodayRecommend',
    sourceFile: 'src/app/pages/check/TodayRecommend.tsx',
    stateKeys: <String>['activeSection'],
    sections: <String>['신체', '마음', '식단'],
    navigateTargets: <String>['/check', '/daily/youtube-query'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '유튜브 추천',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
      RouteActionSpec(
        label: '허브로',
        kind: RouteActionKind.navigate,
        targetPath: '/check',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/report',
    title: '리포트',
    sourceComponent: 'ReportPage',
    sourceFile: 'src/app/pages/report/ReportPage.tsx',
    stateKeys: <String>['topSegment', 'view'],
    sections: <String>['캠프 리포트', '주간 인사이트', '기관 안내'],
    navigateTargets: <String>['/daily/weekly-insight'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '주간 인사이트',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/weekly-insight',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/more',
    title: '더보기',
    sourceComponent: 'MorePage',
    sourceFile: 'src/app/pages/more/MorePage.tsx',
    stateKeys: <String>[
      'showModeSheet',
      'showAccessibility',
      'showNotify',
      'largeText',
      'simpleMode',
      'notifications',
    ],
    sections: <String>['모드', '접근성', '알림', '도움말'],
    navigateTargets: <String>['/help'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '모드 변경', kind: RouteActionKind.sheet),
      RouteActionSpec(
        label: '도움 받기',
        kind: RouteActionKind.navigate,
        targetPath: '/help',
      ),
    ],
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/plan',
    title: '오늘의 계획',
    sourceComponent: 'TodayPlanPage',
    sourceFile: 'src/app/pages/daily/TodayPlanPage.tsx',
    stateKeys: <String>['plans', 'showAddSheet'],
    sections: <String>['체크리스트', '활동 추가'],
    navigateTargets: <String>['/daily/activity/auto-1'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '활동 상세',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/activity/auto-1',
      ),
      RouteActionSpec(label: '추가 시트', kind: RouteActionKind.sheet),
    ],
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/activity/:activityId',
    title: '활동 상세',
    sourceComponent: 'ActivityDetailPage',
    sourceFile: 'src/app/pages/daily/ActivityDetailPage.tsx',
    stateKeys: <String>['activityId(param)'],
    sections: <String>['활동 설명', '준비물', '시작 버튼'],
    navigateTargets: <String>['/daily/youtube-query', '/daily/progress/auto-1'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '진행 화면 시작',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/progress/auto-1',
      ),
      RouteActionSpec(
        label: '유튜브로 이동',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/progress/:activityId',
    title: '활동 진행',
    sourceComponent: 'ActivityProgressPage',
    sourceFile: 'src/app/pages/daily/ActivityProgressPage.tsx',
    stateKeys: <String>['elapsed', 'isPaused', 'isOffline', 'showEndConfirm'],
    sections: <String>['타이머', '일시정지', '오프라인', '종료 확인'],
    navigateTargets: <String>['/daily/complete/auto-1'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '종료 확인', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '완료 화면',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/complete/auto-1',
      ),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/complete/:activityId',
    title: '활동 완료',
    sourceComponent: 'ActivityCompletePage',
    sourceFile: 'src/app/pages/daily/ActivityCompletePage.tsx',
    stateKeys: <String>['moodRating', 'bodyFeeling', 'saved'],
    sections: <String>['평가 입력', '저장 상태'],
    navigateTargets: <String>['/'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '완료 저장', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '홈으로',
        kind: RouteActionKind.navigate,
        targetPath: '/',
      ),
    ],
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/youtube-query',
    title: 'YouTube 추천',
    sourceComponent: 'YouTubeQueryPage',
    sourceFile: 'src/app/pages/daily/YouTubeQueryPage.tsx',
    stateKeys: <String>[
      'activeCategory',
      'selectedChip',
      'copiedQuery',
      'showWhySheet',
      'showSettingsSheet',
      'settings',
    ],
    sections: <String>['카테고리', '쿼리 카드', '설정', '이유 시트'],
    navigateTargets: <String>[
      '/daily/youtube-results?q=sample',
      '/daily/query-templates',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '검색 결과로',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-results?q=sample',
      ),
      RouteActionSpec(
        label: '템플릿 라이브러리',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/query-templates',
      ),
      RouteActionSpec(label: '추천 이유', kind: RouteActionKind.sheet),
      RouteActionSpec(label: '추천 설정', kind: RouteActionKind.sheet),
      RouteActionSpec(label: '복사 토스트', kind: RouteActionKind.toast),
    ],
    hasSheet: true,
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/youtube-results',
    title: 'YouTube 결과',
    sourceComponent: 'YouTubeResultsPage',
    sourceFile: 'src/app/pages/daily/YouTubeResultsPage.tsx',
    stateKeys: <String>['activeFilter', 'viewState'],
    sections: <String>['로딩', '결과 목록', '빈 상태', '에러 상태'],
    navigateTargets: <String>['/daily/youtube-query'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '다시 검색',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-query',
      ),
      RouteActionSpec(label: '결과 새로고침', kind: RouteActionKind.toast),
    ],
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/query-templates',
    title: '검색어 템플릿',
    sourceComponent: 'QueryTemplateLibrary',
    sourceFile: 'src/app/pages/daily/QueryTemplateLibrary.tsx',
    stateKeys: <String>['activeCategory', 'searchText', 'copiedIdx'],
    sections: <String>['카테고리 탭', '검색', '템플릿 리스트'],
    navigateTargets: <String>[
      '/daily/youtube-results?q=template',
      '/daily/youtube-query',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '템플릿 실행',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-results?q=template',
      ),
      RouteActionSpec(label: '복사', kind: RouteActionKind.toast),
    ],
    hasInput: true,
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/food',
    title: '식단 아이디어',
    sourceComponent: 'FoodIdeasPage',
    sourceFile: 'src/app/pages/daily/FoodIdeasPage.tsx',
    stateKeys: <String>['copiedIdx', 'campInterest'],
    sections: <String>['아이디어 카드', '캠프 관심 토글'],
    navigateTargets: <String>['/camp'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '문구 복사', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '캠프 보기',
        kind: RouteActionKind.navigate,
        targetPath: '/camp',
      ),
    ],
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/daily/weekly-insight',
    title: '주간 인사이트',
    sourceComponent: 'WeeklyInsightPage',
    sourceFile: 'src/app/pages/daily/WeeklyInsightPage.tsx',
    stateKeys: <String>['selectedGoal', 'goalSaved'],
    sections: <String>['요약 지표', '목표 선택'],
    navigateTargets: <String>['/report'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '목표 저장', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '리포트로',
        kind: RouteActionKind.navigate,
        targetPath: '/report',
      ),
    ],
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/camp/baseline',
    title: '기준선 체크',
    sourceComponent: 'BaselineChecklistPage',
    sourceFile: 'src/app/pages/camp/BaselineChecklistPage.tsx',
    stateKeys: <String>['items'],
    sections: <String>['체크리스트', '완료율'],
    navigateTargets: <String>['/camp'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '체크 저장', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '캠프로',
        kind: RouteActionKind.navigate,
        targetPath: '/camp',
      ),
    ],
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/camp/measurement-gate',
    title: '재측정 게이트',
    sourceComponent: 'MeasurementGatePage',
    sourceFile: 'src/app/pages/camp/MeasurementGatePage.tsx',
    stateKeys: <String>['items'],
    sections: <String>['재측정 항목', '진행 상태'],
    navigateTargets: <String>['/camp/report-loading'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '리포트 생성 시작',
        kind: RouteActionKind.navigate,
        targetPath: '/camp/report-loading',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/camp/report-loading',
    title: '리포트 생성',
    sourceComponent: 'ReportLoadingPage',
    sourceFile: 'src/app/pages/camp/ReportLoadingPage.tsx',
    stateKeys: <String>['currentStep', 'isDone'],
    sections: <String>['로딩 단계', '완료 안내'],
    navigateTargets: <String>['/camp/report-export'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '내보내기 화면',
        kind: RouteActionKind.navigate,
        targetPath: '/camp/report-export',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/camp/report-export',
    title: '리포트 저장·공유',
    sourceComponent: 'ReportExportPage',
    sourceFile: 'src/app/pages/camp/ReportExportPage.tsx',
    stateKeys: <String>[
      'showShareModal',
      'downloaded',
      'shared',
      'privacySettings',
    ],
    sections: <String>['저장', '공유', '개인정보 설정'],
    navigateTargets: <String>['/report', '/'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '공유 설정', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '리포트 홈',
        kind: RouteActionKind.navigate,
        targetPath: '/report',
      ),
      RouteActionSpec(
        label: '홈으로',
        kind: RouteActionKind.navigate,
        targetPath: '/',
      ),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/coordinator',
    title: '코디네이터 홈',
    sourceComponent: 'CoordinatorHome',
    sourceFile: 'src/app/pages/coordinator/CoordinatorHome.tsx',
    stateKeys: <String>['activeTab'],
    sections: <String>['오늘 할 일', '참가자 현황', '도구 카드'],
    navigateTargets: <String>[
      '/coordinator/report-checklist',
      '/coordinator/notice-template',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '리포트 체크리스트',
        kind: RouteActionKind.navigate,
        targetPath: '/coordinator/report-checklist',
      ),
      RouteActionSpec(
        label: '안내 문구 템플릿',
        kind: RouteActionKind.navigate,
        targetPath: '/coordinator/notice-template',
      ),
    ],
    hasInput: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/coordinator/report-checklist',
    title: '리포트 체크리스트',
    sourceComponent: 'ReportChecklist',
    sourceFile: 'src/app/pages/coordinator/ReportChecklist.tsx',
    stateKeys: <String>['participants', 'expandedId'],
    sections: <String>['참가자 아코디언', '발급 상태'],
    navigateTargets: <String>['/coordinator'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '상태 업데이트', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '코디네이터 홈',
        kind: RouteActionKind.navigate,
        targetPath: '/coordinator',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/coordinator/notice-template',
    title: '안내 문구 템플릿',
    sourceComponent: 'NoticeTemplate',
    sourceFile: 'src/app/pages/coordinator/NoticeTemplate.tsx',
    stateKeys: <String>['activeCategory', 'copiedId', 'searchQuery'],
    sections: <String>['카테고리', '검색', '템플릿 리스트'],
    navigateTargets: <String>['/coordinator'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '템플릿 복사', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '코디네이터 홈',
        kind: RouteActionKind.navigate,
        targetPath: '/coordinator',
      ),
    ],
    hasInput: true,
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/referral/categories',
    title: '연계 기관 분류',
    sourceComponent: 'ReferralCategoryList',
    sourceFile: 'src/app/pages/referral/ReferralCategoryList.tsx',
    stateKeys: <String>['safetyDialog'],
    sections: <String>['카테고리 목록', '안전 확인'],
    navigateTargets: <String>['/referral/pre-visit'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '방문 전 준비',
        kind: RouteActionKind.navigate,
        targetPath: '/referral/pre-visit',
      ),
      RouteActionSpec(label: '안전 다이얼로그', kind: RouteActionKind.dialog),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/referral/pre-visit',
    title: '방문 전 체크리스트',
    sourceComponent: 'PreVisitChecklist',
    sourceFile: 'src/app/pages/referral/PreVisitChecklist.tsx',
    stateKeys: <String>['checked'],
    sections: <String>['준비 항목 체크', '완료 버튼'],
    navigateTargets: <String>['/camp/report-export'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '체크 저장', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '리포트 공유로',
        kind: RouteActionKind.navigate,
        targetPath: '/camp/report-export',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/referral/follow-up',
    title: '연결 확인',
    sourceComponent: 'FollowUpCheck',
    sourceFile: 'src/app/pages/referral/FollowUpCheck.tsx',
    stateKeys: <String>['answer', 'safetyDialog'],
    sections: <String>['응답 선택', '후속 안내'],
    navigateTargets: <String>[
      '/report',
      '/',
      '/referral/categories',
      '/referral/pre-visit',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '예/아니오 응답', kind: RouteActionKind.submit),
      RouteActionSpec(label: '안전 도움', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '리포트로',
        kind: RouteActionKind.navigate,
        targetPath: '/report',
      ),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/help',
    title: '도움 받기',
    sourceComponent: 'HelpPage',
    sourceFile: 'src/app/pages/more/HelpPage.tsx',
    stateKeys: <String>['openFaq', 'safetyDialog'],
    sections: <String>['FAQ', '연락/기관연결', '안전 도움'],
    navigateTargets: <String>[
      '/referral/categories',
      '/referral/follow-up',
      '/referral/pre-visit',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: 'FAQ 토글', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '기관 연결',
        kind: RouteActionKind.navigate,
        targetPath: '/referral/categories',
      ),
      RouteActionSpec(label: '긴급 도움', kind: RouteActionKind.dialog),
    ],
    hasDialog: true,
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/detail-spec',
    title: '디테일 스펙',
    sourceComponent: 'DetailSpecPage',
    sourceFile: 'src/app/pages/library/DetailSpecPage.tsx',
    stateKeys: <String>[
      'activeSection',
      'modeKey',
      'showExplain',
      'showSafety',
      'stepperVal',
      'planItems',
      'consentA',
      'consentB',
    ],
    sections: <String>['세그먼트', '컴포넌트 샘플', '시트/다이얼로그'],
    navigateTargets: <String>['/more'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '설명 시트', kind: RouteActionKind.sheet),
      RouteActionSpec(label: '안전 다이얼로그', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '더보기로',
        kind: RouteActionKind.navigate,
        targetPath: '/more',
      ),
    ],
    hasDialog: true,
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/copy',
    title: '카피 라이브러리',
    sourceComponent: 'CopyLibraryPage',
    sourceFile: 'src/app/pages/library/CopyLibraryPage.tsx',
    stateKeys: <String>['active', 'copiedId'],
    sections: <String>['섹션 탭', '카피 카드'],
    navigateTargets: <String>['/more'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '문구 복사', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '더보기로',
        kind: RouteActionKind.navigate,
        targetPath: '/more',
      ),
    ],
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/states',
    title: '상태 라이브러리',
    sourceComponent: 'StateLibraryPage',
    sourceFile: 'src/app/pages/library/StateLibraryPage.tsx',
    stateKeys: <String>['active'],
    sections: <String>['empty/loading/error/disabled/success 상태'],
    navigateTargets: <String>['/more'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '상태 전환', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '더보기로',
        kind: RouteActionKind.navigate,
        targetPath: '/more',
      ),
    ],
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/ai-reco-rules',
    title: 'AI 추천 룰 스펙',
    sourceComponent: 'AIRecoRuleSpecPage',
    sourceFile: 'src/app/pages/library/AIRecoRuleSpecPage.tsx',
    stateKeys: <String>['open'],
    sections: <String>['룰 아코디언', '다음 문서 링크'],
    navigateTargets: <String>[
      '/library/ai-reco-scenarios',
      '/library/ai-reco-json',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '시나리오 문서',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-scenarios',
      ),
      RouteActionSpec(
        label: 'JSON 문서',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-json',
      ),
      RouteActionSpec(label: '설명 시트', kind: RouteActionKind.sheet),
    ],
    hasSheet: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/ai-reco-scenarios',
    title: 'AI 추천 시나리오',
    sourceComponent: 'AIRecoScenariosPage',
    sourceFile: 'src/app/pages/library/AIRecoScenariosPage.tsx',
    stateKeys: <String>['showWhy', 'filterCat'],
    sections: <String>['카테고리 필터', '시나리오 카드'],
    navigateTargets: <String>['/daily/youtube-results?q=scenario'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '시나리오 실행',
        kind: RouteActionKind.navigate,
        targetPath: '/daily/youtube-results?q=scenario',
      ),
      RouteActionSpec(label: '왜 추천?', kind: RouteActionKind.dialog),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/library/ai-reco-reason-mapping',
    title: 'Reason 매핑',
    sourceComponent: 'AIRecoReasonMappingPage',
    sourceFile: 'src/app/pages/library/AIRecoReasonMappingPage.tsx',
    stateKeys: <String>['open'],
    sections: <String>['코드 매핑 표', '문서 링크'],
    navigateTargets: <String>[
      '/library/ai-reco-pseudocode',
      '/library/ai-reco-scenarios',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '의사코드 문서',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-pseudocode',
      ),
      RouteActionSpec(
        label: '시나리오 문서',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-scenarios',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/library/ai-reco-pseudocode',
    title: 'AI 의사코드',
    sourceComponent: 'AIRecoPseudocodePage',
    sourceFile: 'src/app/pages/library/AIRecoPseudocodePage.tsx',
    stateKeys: <String>[],
    sections: <String>['의사코드 블록', '문서 링크'],
    navigateTargets: <String>[
      '/library/ai-reco-scenarios',
      '/library/ai-reco-reason-mapping',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '시나리오 문서',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-scenarios',
      ),
      RouteActionSpec(
        label: 'Reason 매핑',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-reason-mapping',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/library/ai-reco-json',
    title: 'AI 추천 JSON',
    sourceComponent: 'AIRecoJSONPage',
    sourceFile: 'src/app/pages/library/AIRecoJSONPage.tsx',
    stateKeys: <String>['copied'],
    sections: <String>['JSON 코드', '복사 상태'],
    navigateTargets: <String>[
      '/library/ai-reco-scenarios',
      '/library/ai-reco-rules',
    ],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: 'JSON 복사', kind: RouteActionKind.toast),
      RouteActionSpec(
        label: '룰 스펙',
        kind: RouteActionKind.navigate,
        targetPath: '/library/ai-reco-rules',
      ),
    ],
    hasToast: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/elder',
    title: '어르신 홈',
    sourceComponent: 'ElderHome',
    sourceFile: 'src/app/pages/elder/ElderHome.tsx',
    stateKeys: <String>['selectedCategory', 'expandedStatus'],
    sections: <String>['오늘 컨디션 레이더', '오늘 할 일', '추천 영상'],
    navigateTargets: <String>['/elder/check', '/elder/explore', '/elder/more'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '체크 시작',
        kind: RouteActionKind.navigate,
        targetPath: '/elder/check',
      ),
      RouteActionSpec(
        label: '캠프 찾기',
        kind: RouteActionKind.navigate,
        targetPath: '/elder/explore',
      ),
      RouteActionSpec(
        label: '더보기',
        kind: RouteActionKind.navigate,
        targetPath: '/elder/more',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/elder/check',
    title: '어르신 체크',
    sourceComponent: 'ElderCheck',
    sourceFile: 'src/app/pages/elder/ElderCheck.tsx',
    stateKeys: <String>['stepIndex', 'showFollowUp', 'answers'],
    sections: <String>['6단계 체크', '보조질문', '완료 요약'],
    navigateTargets: <String>['/elder', '/elder/report'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '다음 단계', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '홈으로',
        kind: RouteActionKind.navigate,
        targetPath: '/elder',
      ),
    ],
    hasFormValidation: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/elder/report',
    title: '어르신 리포트',
    sourceComponent: 'ElderReport',
    sourceFile: 'src/app/pages/elder/ElderReport.tsx',
    stateKeys: <String>['expandedCat', 'showAIDetail'],
    sections: <String>['주간 레이더 비교', 'AI 주간 해설', '항목별 변화', '이모지 달력'],
    navigateTargets: <String>['/elder', '/elder/check'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '상세 펼치기', kind: RouteActionKind.dialog),
      RouteActionSpec(
        label: '체크로 이동',
        kind: RouteActionKind.navigate,
        targetPath: '/elder/check',
      ),
    ],
    hasDialog: true,
  ),
  RouteFeatureSpec(
    pathPattern: '/elder/explore',
    title: '어르신 캠프 찾기',
    sourceComponent: 'ElderExplore',
    sourceFile: 'src/app/pages/elder/ElderExplore.tsx',
    stateKeys: <String>[],
    sections: <String>['추천 프로그램 카드', '전화 문의 안내'],
    navigateTargets: <String>['/explore/program/:programId', '/elder'],
    actions: <RouteActionSpec>[
      RouteActionSpec(
        label: '프로그램 상세',
        kind: RouteActionKind.navigate,
        targetPath: '/explore/program/p1',
      ),
      RouteActionSpec(
        label: '홈으로',
        kind: RouteActionKind.navigate,
        targetPath: '/elder',
      ),
    ],
  ),
  RouteFeatureSpec(
    pathPattern: '/elder/more',
    title: '어르신 더보기',
    sourceComponent: 'ElderMore',
    sourceFile: 'src/app/pages/elder/ElderMore.tsx',
    stateKeys: <String>['elderMode'],
    sections: <String>['큰 메뉴 카드', '어르신 모드 토글'],
    navigateTargets: <String>['/elder', '/help', '/'],
    actions: <RouteActionSpec>[
      RouteActionSpec(label: '어르신 모드 토글', kind: RouteActionKind.submit),
      RouteActionSpec(
        label: '일반 모드',
        kind: RouteActionKind.navigate,
        targetPath: '/',
      ),
    ],
  ),
];

RouteFeatureSpec? findRouteSpec(String path) {
  for (final RouteFeatureSpec spec in routeCatalog) {
    if (_matchPath(path, spec.pathPattern)) {
      return spec;
    }
  }
  return null;
}

bool _matchPath(String actualPath, String pattern) {
  final List<String> actualSegments = actualPath
      .split('/')
      .where((String s) => s.isNotEmpty)
      .toList();
  final List<String> patternSegments = pattern
      .split('/')
      .where((String s) => s.isNotEmpty)
      .toList();

  if (actualSegments.length != patternSegments.length) {
    if (pattern == '/' && actualPath == '/') return true;
    return false;
  }

  for (int i = 0; i < patternSegments.length; i += 1) {
    final String p = patternSegments[i];
    final String a = actualSegments[i];
    if (p.startsWith(':')) {
      continue;
    }
    if (p != a) {
      return false;
    }
  }
  return true;
}
