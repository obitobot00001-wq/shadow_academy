import 'package:flutter/material.dart';

const shadowBg = Color(0xFF080B12);
const shadowPanel = Color(0xFF111827);
const shadowPanel2 = Color(0xFF172235);
const shadowCyan = Color(0xFF35D9F5);
const shadowPurple = Color(0xFF9B7BFF);

ThemeData buildShadowTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: shadowBg,
      colorScheme: const ColorScheme.dark(
        primary: shadowCyan,
        secondary: shadowPurple,
        surface: shadowPanel,
        onSurface: Color(0xFFEAF2FF),
      ),
      fontFamily: 'sans-serif',
      appBarTheme: const AppBarTheme(
        backgroundColor: shadowBg,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: shadowPanel2,
        hintStyle: const TextStyle(color: Color(0xFF8190A8)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0x2235D9F5))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: shadowCyan)),
      ),
      cardTheme: CardThemeData(
        color: shadowPanel,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Color(0x1CFFFFFF))),
      ),
    );
