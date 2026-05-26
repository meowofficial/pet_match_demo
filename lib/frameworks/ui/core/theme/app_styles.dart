import 'package:flutter/material.dart';

abstract class AppStyles {
  static const fontFamily = 'Manrope';

  static const baseTextStyle = TextStyle(
    inherit: false,
    textBaseline: .alphabetic,
    fontFamily: fontFamily,
    height: 1.0,
    letterSpacing: 0,
    decoration: .none,
    color: Colors.red,
  );
}
