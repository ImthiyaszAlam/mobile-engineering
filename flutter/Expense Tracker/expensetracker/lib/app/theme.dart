import 'package:flutter/material.dart';

class AppTheme(){

  static const _seed = Color(0xFF5B4CDB);
  static ThemeData light()=>ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.light)
  );
}