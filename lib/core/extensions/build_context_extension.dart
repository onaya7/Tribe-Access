import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext {
  /// Returns the current [ThemeData] of the context.
  ThemeData get theme => Theme.of(this);

  /// Returns the current [TextTheme] of the context.
  TextTheme get textTheme => theme.textTheme;

  /// Returns the current [ColorScheme] of the context.
  ColorScheme get colorScheme => theme.colorScheme;

  /// Returns the current [Brightness] of the context.
  Brightness get brightness => theme.brightness;
}
