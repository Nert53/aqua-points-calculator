import 'package:material_ui/material_ui.dart';

ThemeData lightMode = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(0, 0, 63, 100),
      brightness: Brightness.light),
);

ThemeData darkMode = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(0, 0, 63, 100),
      brightness: Brightness.dark),
);
