import 'package:flutter/widgets.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Pretendard';

  static const double _lh12 = 1.2;
  static const double _lh14 = 1.4;
  static const double _lh15 = 1.5;

  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: _lh14,
    letterSpacing: 0,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle title16 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle title15 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle body14 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle body13 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle body12 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle body11 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: _lh15,
    letterSpacing: 0,
  );

  static const TextStyle body10 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    height: _lh12,
    letterSpacing: 0,
  );
}
