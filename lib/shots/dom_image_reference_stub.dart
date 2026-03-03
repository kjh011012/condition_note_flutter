import 'package:flutter/widgets.dart';

class DomImageReference extends StatelessWidget {
  const DomImageReference({
    super.key,
    required this.url,
    required this.width,
    required this.height,
  });

  final String url;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width, height: height);
  }
}
