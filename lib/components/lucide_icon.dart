import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../design_system/icons.dart';

class LucideIcon extends StatelessWidget {
  const LucideIcon({
    super.key,
    required this.reactName,
    required this.size,
    required this.color,
  });

  final String reactName;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AppIcons.byReactName(reactName),
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
