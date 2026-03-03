import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/typography.dart';
import '../state/app_state.dart';
import 'router.dart';

class ConditionNoteApp extends StatelessWidget {
  const ConditionNoteApp({
    super.key,
    this.initialRoute = '/',
  });

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppState();
    return AppStateScope(
      appState: appState,
      child: MaterialApp(
        title: 'Condition Note Flutter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: false,
          fontFamily: AppTypography.fontFamily,
          scaffoldBackgroundColor: AppColors.background,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        initialRoute: initialRoute,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
