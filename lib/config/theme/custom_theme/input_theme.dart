import 'package:flutter/material.dart';

class TInputDecorationTheme {
  TInputDecorationTheme._();

  static InputDecorationTheme inputDecorationThemeLight = InputDecorationTheme(
    filled: true,
    fillColor: Colors.grey[200], // Dark gray background
    labelStyle: const TextStyle(color: Colors.black26),
    hintStyle: const TextStyle(color: Colors.grey),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.green[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    // errorStyle: const TextStyle(color: Colors.redAccent),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  );

  static InputDecorationTheme inputDecorationThemeDark = InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF4A4A4A), // Dark gray background
    labelStyle: const TextStyle(color: Colors.white),
    hintStyle: const TextStyle(color: Colors.grey),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.green[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red[300]!, width: 1.5),
      borderRadius: BorderRadius.circular(4),
    ),
    errorStyle: const TextStyle(
      color: Color(0xFFF2B8B5),
      fontSize: 12,
      fontFamily: 'Roboto',
      fontWeight: FontWeight.w400,
      height: 0.11,
      letterSpacing: 0.40,
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  );
}
