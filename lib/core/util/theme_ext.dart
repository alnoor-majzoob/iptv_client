import 'package:flutter/material.dart';

extension ThemeExt on BuildContext {
  ColorScheme get scheme => ColorScheme.of(this);
  TextTheme get textTheme => TextTheme.of(this);
}
