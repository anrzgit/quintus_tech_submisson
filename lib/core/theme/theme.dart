import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class AppTheme {
  //
  static final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: BorderSide.none,
  );
  static final _focusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: const BorderSide(
      color: Color.fromRGBO(187, 63, 221, 1),
      width: 2.0,
    ),
  );

  //

  static final _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      backgroundColor: const Color.fromRGBO(187, 63, 221, 1),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  );

  static final _chipTheme = ChipThemeData(
    backgroundColor: AppPallete.backgroundColor,
    side: BorderSide.none,
  );

  static final darkThemeMode = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppPallete.backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color.fromRGBO(52, 51, 67, 1),
      border: _border,
      focusedBorder: _focusedBorder,
      hintStyle: const TextStyle(color: Colors.grey),
    ),
    elevatedButtonTheme: _elevatedButtonTheme,
    chipTheme: _chipTheme,
  );

  ////
  ///
  static final _lightBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: const BorderSide(color: Color(0xFFE0E0E0)), // Light grey border
  );

  static final _lightFocusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.0),
    borderSide: const BorderSide(
      color: Color.fromRGBO(187, 63, 221, 1), // Your primary purple
      width: 2.0,
    ),
  );
  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: const Color(0xFFF0F0F0), // Light grey for chips
      side: BorderSide.none,
      labelStyle: const TextStyle(color: Colors.black),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF5F5F5), // Slightly off-white fill
      border: _lightBorder,
      focusedBorder: _lightFocusedBorder,
      hintStyle: const TextStyle(color: Colors.grey),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        backgroundColor: const Color.fromRGBO(
          187,
          63,
          221,
          1,
        ), // Primary purple
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
