import 'package:condition_note_flutter/app/app.dart';
import 'package:condition_note_flutter/screens/feature_route_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('all migrated routes render without build exceptions', (
    WidgetTester tester,
  ) async {
    final List<String> routes = <String>[
      '/onboarding',
      '/select-role',
      '/',
      '/camp',
      '/check',
      '/check/mind',
      '/check/stress',
      '/check/brain',
      '/check/play',
      '/check/sleep',
      '/check/recommend',
      '/report',
      '/more',
      '/daily/plan',
      '/daily/activity/auto-1',
      '/daily/progress/auto-1',
      '/daily/complete/auto-1',
      '/daily/youtube-query',
      '/daily/youtube-results?q=산책',
      '/daily/query-templates',
      '/daily/food',
      '/daily/weekly-insight',
      '/camp/baseline',
      '/camp/measurement-gate',
      '/camp/report-loading',
      '/camp/report-export',
      '/coordinator',
      '/coordinator/report-checklist',
      '/coordinator/notice-template',
      '/referral/categories',
      '/referral/pre-visit',
      '/referral/follow-up',
      '/help',
      '/library/detail-spec',
      '/library/copy',
      '/library/states',
      '/library/ai-reco-rules',
      '/library/ai-reco-scenarios',
      '/library/ai-reco-reason-mapping',
      '/library/ai-reco-pseudocode',
      '/library/ai-reco-json',
      '/explore',
      '/explore/village/v1',
      '/explore/program/p1',
      '/explore/booking/p1',
      '/explore/bookings',
      '/village',
      '/village/schedule',
      '/village/meal',
      '/village/room',
      '/village/notices',
      '/village/inquiry',
      '/village/entrance',
      '/village/select',
      '/village/history',
      '/village/completion',
      '/guardian',
      '/guardian/trends',
      '/guardian/risk',
      '/guardian/report',
      '/guardian/programs',
      '/guardian/inquiry',
      '/guardian/consent',
      '/guardian/settings',
      '/guardian/alerts',
      '/guardian/access-expired',
      '/coord',
      '/coord/camp-select',
      '/coord/sessions',
      '/coord/check-report',
      '/coord/participants',
      '/coord/participant-detail',
      '/coord/issues',
      '/coord/issues/create',
      '/coord/alerts',
      '/coord/record',
      '/coord/escalate',
      '/coord/guardian-inquiries',
      '/coord/settings',
      '/admin',
      '/admin/participants',
      '/admin/programs',
      '/admin/programs/detail',
      '/admin/menu',
      '/admin/menu/detail',
      '/admin/rooms',
      '/admin/more',
      '/admin/bookings',
      '/admin/data-stats',
      '/admin/check-review',
      '/admin/analytics',
    ];

    for (final String route in routes) {
      await tester.pumpWidget(ConditionNoteApp(initialRoute: route));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull, reason: 'route=$route');
      expect(find.byType(MaterialApp), findsOneWidget, reason: 'route=$route');
      expect(
        find.byType(FeatureRouteScreen),
        findsNothing,
        reason: 'route=$route should not use generic fallback screen',
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    }
  });
}
