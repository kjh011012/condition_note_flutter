import 'package:flutter/material.dart';

import '../components/mobile_shell.dart';
import '../screens/home_router_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/route_replacement_screens.dart';
import '../screens/unknown_route_screen.dart';
import '../shots/card_representative_shot_screen.dart';
import '../shots/shot_harness_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final String name = settings.name ?? '/';
    final Uri uri = Uri.parse(name);
    final Map<String, String> baseQuery = Uri.base.queryParameters;
    final String? effectiveShot = uri.queryParameters['shot'] ?? baseQuery['shot'];
    final String effectiveState =
        uri.queryParameters['state'] ?? baseQuery['state'] ?? 'normal';

    if (effectiveShot == 'card_representative') {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => CardRepresentativeShotScreen(stateName: effectiveState),
      );
    }

    if (uri.path == '/__shot/card_representative') {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => CardRepresentativeShotScreen(stateName: effectiveState),
      );
    }

    if (uri.path.startsWith('/__shot/')) {
      final String shotId = uri.path.replaceFirst('/__shot/', '');
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => ShotHarnessScreen(shotId: shotId),
      );
    }

    Widget page;
    final bool shouldWrapShell;

    if (uri.path == '/onboarding') {
      page = const OnboardingScreen();
      shouldWrapShell = false;
    } else if (uri.path == '/') {
      page = const HomeRouterScreen();
      shouldWrapShell = true;
    } else {
      page = buildRouteReplacementScreen(path: uri.path, uri: uri) ??
          UnknownRouteScreen(path: uri.path);
      shouldWrapShell = !_noShellPaths.contains(uri.path);
    }

    if (shouldWrapShell) {
      page = MobileShell(currentPath: uri.path, child: page);
    } else {
      page = Material(color: Colors.transparent, child: page);
    }

    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => page,
    );
  }
}

const Set<String> _noShellPaths = <String>{
  '/onboarding',
  '/select-role',
  '/village/entrance',
  '/village/select',
  '/village/history',
  '/village/completion',
};
