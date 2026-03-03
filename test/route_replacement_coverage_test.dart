import 'package:condition_note_flutter/data/route_catalog.dart';
import 'package:condition_note_flutter/screens/route_replacement_screens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('all React routes (except onboarding/home) map to dedicated replacement', () {
    for (final RouteFeatureSpec spec in routeCatalog) {
      if (spec.pathPattern == '/onboarding' || spec.pathPattern == '/') {
        continue;
      }

      final String concretePath = _concretePath(spec.pathPattern);
      final Uri uri = Uri.parse(concretePath);
      final Object? widget = buildRouteReplacementScreen(path: uri.path, uri: uri);

      expect(
        widget,
        isNotNull,
        reason: 'missing dedicated replacement for ${spec.pathPattern} (sample: $concretePath)',
      );
    }
  });
}

String _concretePath(String pathPattern) {
  if (pathPattern == '/daily/activity/:activityId') {
    return '/daily/activity/auto-1';
  }
  if (pathPattern == '/daily/progress/:activityId') {
    return '/daily/progress/auto-1';
  }
  if (pathPattern == '/daily/complete/:activityId') {
    return '/daily/complete/auto-1';
  }
  return pathPattern;
}
