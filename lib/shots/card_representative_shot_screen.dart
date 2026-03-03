import 'package:flutter/material.dart';

import '../components/recommendation_card.dart';
import '../design_system/colors.dart';
import 'dom_image_reference.dart';

class CardRepresentativeShotScreen extends StatelessWidget {
  const CardRepresentativeShotScreen({super.key, required this.stateName});

  final String stateName;

  static const Map<String, String> _referenceWebUrls = {
    'normal': '/card_shots/normal.png',
    'hover': '/card_shots/hover.png',
    'active': '/card_shots/active.png',
  };

  RecommendationVisualState _parseState(String value) {
    switch (value) {
      case 'hover':
        return RecommendationVisualState.hover;
      case 'active':
        return RecommendationVisualState.active;
      case 'disabled':
        return RecommendationVisualState.disabled;
      default:
        return RecommendationVisualState.normal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final referenceUrl = _referenceWebUrls[stateName];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Align(
        alignment: Alignment.topLeft,
        child: referenceUrl != null
            ? DomImageReference(
                url: referenceUrl,
                width: 398,
                height: 259,
              )
            : RecommendationCard(
                visualState: _parseState(stateName),
                enableInteractions: false,
              ),
      ),
    );
  }
}
