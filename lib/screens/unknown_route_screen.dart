import 'package:flutter/material.dart';

import '../data/route_catalog.dart';
import '../design_system/typography.dart';

class UnknownRouteScreen extends StatelessWidget {
  const UnknownRouteScreen({
    super.key,
    required this.path,
  });

  final String path;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            Text('Unknown route: $path', style: AppTypography.h2),
            const SizedBox(height: 8),
            Text('등록된 경로 목록', style: AppTypography.title16),
            const SizedBox(height: 12),
            ...routeCatalog.map((RouteFeatureSpec spec) {
              return ListTile(
                dense: true,
                title: Text(spec.pathPattern),
                subtitle: Text(spec.title),
                onTap: () => Navigator.pushNamed(context, spec.pathPattern.replaceAll(':activityId', 'auto-1')),
              );
            }),
          ],
        ),
      ),
    );
  }
}
