import 'package:flutter/material.dart';

import '../state/app_state.dart';

class Village {
  const Village({
    required this.id,
    required this.name,
    required this.logo,
    required this.primaryColor,
    required this.secondaryColor,
    required this.region,
    required this.description,
  });

  final String id;
  final String name;
  final String logo;
  final Color primaryColor;
  final Color secondaryColor;
  final String region;
  final String description;
}

class Program {
  const Program({
    required this.id,
    required this.villageId,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.price,
    required this.capacity,
    required this.enrolled,
    required this.status,
    required this.includes,
    required this.purpose,
  });

  final String id;
  final String villageId;
  final String name;
  final String startDate;
  final String endDate;
  final int price;
  final int capacity;
  final int enrolled;
  final String status;
  final List<String> includes;
  final List<String> purpose;
}

class Participation {
  const Participation({
    required this.id,
    required this.userId,
    required this.villageId,
    required this.programId,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.reservationStatus,
  });

  final String id;
  final String userId;
  final String villageId;
  final String programId;
  final String startDate;
  final String endDate;
  final String status;
  final String reservationStatus;
}

class CoordinatorInfo {
  const CoordinatorInfo({
    required this.name,
    required this.photo,
    required this.phone,
    required this.workHours,
  });

  final String name;
  final String photo;
  final String phone;
  final String workHours;
}

const List<Village> villages = <Village>[
  Village(
    id: 'v1',
    name: '고라데이 치유마을',
    logo: '🏔️',
    primaryColor: Color(0xFF1B7A4B),
    secondaryColor: Color(0xFFE8F5EE),
    region: '강원도 횡성',
    description: '자연 속에서 몸과 마음의 균형을 찾는 힐링 공간',
  ),
  Village(
    id: 'v2',
    name: '해솔 치유마을',
    logo: '🌊',
    primaryColor: Color(0xFF0EA5E9),
    secondaryColor: Color(0xFFE0F2FE),
    region: '전남 완도',
    description: '바다와 숲이 만나는 해양 치유 프로그램',
  ),
  Village(
    id: 'v3',
    name: '들꽃 치유마을',
    logo: '🌸',
    primaryColor: Color(0xFFEC4899),
    secondaryColor: Color(0xFFFCE7F3),
    region: '경북 예천',
    description: '사계절 꽃과 함께하는 정서 안정 프로그램',
  ),
  Village(
    id: 'v4',
    name: '솔바람 치유마을',
    logo: '🌲',
    primaryColor: Color(0xFF059669),
    secondaryColor: Color(0xFFD1FAE5),
    region: '충북 제천',
    description: '편백숲 치유와 명상 중심 프로그램',
  ),
  Village(
    id: 'v5',
    name: '달빛 치유마을',
    logo: '🌙',
    primaryColor: Color(0xFF7C3AED),
    secondaryColor: Color(0xFFF3E8FF),
    region: '전북 무주',
    description: '밤하늘 아래 수면 개선과 스트레스 관리',
  ),
];

const List<Program> programs = <Program>[
  Program(
    id: 'p1',
    villageId: 'v1',
    name: '3월 치유캠프',
    startDate: '2026-03-10',
    endDate: '2026-03-17',
    price: 890000,
    capacity: 25,
    enrolled: 18,
    status: 'active',
    includes: <String>['식단', '숙소', '프로그램'],
    purpose: <String>['수면', '스트레스'],
  ),
  Program(
    id: 'p2',
    villageId: 'v1',
    name: '4월 봄맞이 캠프',
    startDate: '2026-04-07',
    endDate: '2026-04-14',
    price: 950000,
    capacity: 25,
    enrolled: 8,
    status: 'upcoming',
    includes: <String>['식단', '숙소', '프로그램'],
    purpose: <String>['리듬', '인지'],
  ),
  Program(
    id: 'p3',
    villageId: 'v2',
    name: '해양 치유 3기',
    startDate: '2026-03-20',
    endDate: '2026-03-27',
    price: 1100000,
    capacity: 20,
    enrolled: 14,
    status: 'upcoming',
    includes: <String>['식단', '숙소', '프로그램', '해양 체험'],
    purpose: <String>['스트레스', '사회활동'],
  ),
  Program(
    id: 'p4',
    villageId: 'v3',
    name: '꽃길 힐링 프로그램',
    startDate: '2026-04-15',
    endDate: '2026-04-22',
    price: 780000,
    capacity: 15,
    enrolled: 5,
    status: 'upcoming',
    includes: <String>['식단', '숙소', '프로그램'],
    purpose: <String>['정서', '사회활동'],
  ),
  Program(
    id: 'p5',
    villageId: 'v4',
    name: '편백숲 명상캠프',
    startDate: '2026-05-01',
    endDate: '2026-05-08',
    price: 820000,
    capacity: 20,
    enrolled: 3,
    status: 'upcoming',
    includes: <String>['식단', '숙소', '프로그램'],
    purpose: <String>['수면', '스트레스'],
  ),
  Program(
    id: 'p6',
    villageId: 'v1',
    name: '2월 동계 힐링',
    startDate: '2026-02-10',
    endDate: '2026-02-17',
    price: 850000,
    capacity: 25,
    enrolled: 22,
    status: 'completed',
    includes: <String>['식단', '숙소', '프로그램'],
    purpose: <String>['수면', '리듬'],
  ),
  Program(
    id: 'p7',
    villageId: 'v5',
    name: '달빛 수면캠프',
    startDate: '2026-03-25',
    endDate: '2026-04-01',
    price: 920000,
    capacity: 18,
    enrolled: 10,
    status: 'upcoming',
    includes: <String>['식단', '숙소', '프로그램', '수면 측정'],
    purpose: <String>['수면'],
  ),
];

const List<Participation> participations = <Participation>[
  Participation(
    id: 'pt1',
    userId: 'u1',
    villageId: 'v1',
    programId: 'p1',
    startDate: '2026-03-10',
    endDate: '2026-03-17',
    status: 'active',
    reservationStatus: 'paid',
  ),
  Participation(
    id: 'pt2',
    userId: 'u1',
    villageId: 'v2',
    programId: 'p3',
    startDate: '2026-03-20',
    endDate: '2026-03-27',
    status: 'confirmed',
    reservationStatus: 'paid',
  ),
  Participation(
    id: 'pt3',
    userId: 'u1',
    villageId: 'v1',
    programId: 'p6',
    startDate: '2026-02-10',
    endDate: '2026-02-17',
    status: 'completed',
    reservationStatus: 'paid',
  ),
];

const CoordinatorInfo coordinatorInfo = CoordinatorInfo(
  name: '이수진 코디네이터',
  photo: '👩‍⚕️',
  phone: '010-1234-5678',
  workHours: '08:00~20:00',
);

class VillageStore {
  VillageStore(this._appState);

  final AppState _appState;
  static const String _activeParticipationKey = 'village.activeParticipationId';

  Participation? get activeParticipation {
    final String activeId =
        (_appState.readMemory(_activeParticipationKey) as String?) ?? 'pt1';
    return participations.firstWhere(
      (Participation p) => p.id == activeId,
      orElse: () => participations.first,
    );
  }

  Village? get activeVillage {
    final Participation? participation = activeParticipation;
    if (participation == null) return null;
    return getVillage(participation.villageId);
  }

  Program? get activeProgram {
    final Participation? participation = activeParticipation;
    if (participation == null) return null;
    return getProgram(participation.programId);
  }

  Village? getVillage(String id) {
    for (final Village village in villages) {
      if (village.id == id) return village;
    }
    return null;
  }

  Program? getProgram(String id) {
    for (final Program program in programs) {
      if (program.id == id) return program;
    }
    return null;
  }

  void enterVillage(String participationId) {
    _appState.writeMemory(_activeParticipationKey, participationId);
  }

  void exitVillage() {
    _appState.writeMemory(_activeParticipationKey, null);
  }

  int getDaysRemaining() {
    final Participation? participation = activeParticipation;
    if (participation == null) return 0;
    final DateTime end = DateTime.parse(participation.endDate);
    final DateTime now = DateTime(2026, 3, 2);
    return end.difference(now).inDays.clamp(0, 999);
  }

  int getProgressPercent() {
    final Participation? participation = activeParticipation;
    if (participation == null) return 0;
    final DateTime start = DateTime.parse(participation.startDate);
    final DateTime end = DateTime.parse(participation.endDate);
    final DateTime now = DateTime(2026, 3, 2);
    if (now.isBefore(start)) return 0;
    if (now.isAfter(end)) return 100;
    final int total = end.difference(start).inDays;
    if (total <= 0) return 0;
    final int spent = now.difference(start).inDays;
    return ((spent / total) * 100).round().clamp(0, 100);
  }

  List<Participation> getActiveParticipations() {
    return participations
        .where((Participation p) => p.status == 'active')
        .toList(growable: false);
  }

  List<Participation> getUpcomingParticipations() {
    return participations
        .where((Participation p) => p.status == 'confirmed')
        .toList(growable: false);
  }

  List<Participation> getPastParticipations() {
    return participations
        .where((Participation p) => p.status == 'completed')
        .toList(growable: false);
  }
}
