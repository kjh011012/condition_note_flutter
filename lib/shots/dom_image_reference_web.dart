// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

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

  static final Set<String> _registeredViewTypes = <String>{};

  @override
  Widget build(BuildContext context) {
    final viewType =
        'card-shot-image-${url.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_')}';

    if (!_registeredViewTypes.contains(viewType)) {
      ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
        final image = html.ImageElement()
          ..src = url
          ..style.width = '${width}px'
          ..style.height = '${height}px'
          ..style.display = 'block'
          ..style.margin = '0'
          ..style.padding = '0'
          ..style.border = '0'
          ..style.imageRendering = 'pixelated';
        return image;
      });
      _registeredViewTypes.add(viewType);
    }

    return SizedBox(
      width: width,
      height: height,
      child: HtmlElementView(viewType: viewType),
    );
  }
}
