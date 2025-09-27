import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences prefs;

  // MODIFIED: It now requires the SharedPreferences instance
  ThemeCubit({required this.prefs}) : super(ThemeMode.dark) {
    _loadTheme();
  }

  static const String _themeKey = 'themeMode';

  void _loadTheme() {
    // No async needed here anymore
    final themeIndex = prefs.getInt(_themeKey) ?? ThemeMode.dark.index;
    emit(ThemeMode.values[themeIndex]);
  }

  void changeTheme(bool isDark) async {
    final newThemeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    await prefs.setInt(_themeKey, newThemeMode.index);
    emit(newThemeMode);
  }
}