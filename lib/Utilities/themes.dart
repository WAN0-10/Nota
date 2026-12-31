import 'package:material_ui/material_ui.dart';

const _ink = Color(0xFF17211B);
const _cream = Color(0xFFF7F5EE);
const _green = Color(0xFF1F6D4D);
const _lime = Color(0xFFB9D66B);
const _dark = Color(0xFF101713);

ThemeData lightMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: _cream,
  colorScheme: const ColorScheme.light(
    primary: _green,
    secondary: _lime,
    surface: _cream,
    onSurface: _ink,
    onPrimary: Colors.white,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _cream,
    foregroundColor: _ink,
    elevation: 0,
    scrolledUnderElevation: 0,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFF0EEE6),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: _green,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
);

ThemeData darkMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: _dark,
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF70C89B),
    secondary: _lime,
    surface: _dark,
    onSurface: Color(0xFFEAF1EC),
    onPrimary: Color(0xFF102116),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _dark,
    foregroundColor: Color(0xFFEAF1EC),
    elevation: 0,
    scrolledUnderElevation: 0,
  ),
  cardTheme: CardThemeData(
    color: const Color(0xFF19231D),
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: const Color(0xFF19231D),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF26312A),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFF70C89B),
      foregroundColor: const Color(0xFF102116),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  ),
);
