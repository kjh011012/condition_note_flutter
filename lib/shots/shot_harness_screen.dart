import 'package:flutter/material.dart';

import '../design_system/colors.dart';
import '../design_system/spacing.dart';
import '../design_system/typography.dart';

class ShotHarnessScreen extends StatelessWidget {
  const ShotHarnessScreen({super.key, required this.shotId});

  final String shotId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Container(
          width: 430,
          height: double.infinity,
          color: AppColors.background,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Text(
            'SHOT:$shotId',
            style: AppTypography.body14.copyWith(color: AppColors.foreground),
          ),
        ),
      ),
    );
  }
}
