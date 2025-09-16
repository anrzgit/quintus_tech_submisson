import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/core/common/constants.dart';
import 'package:quintus_tech_assignment/core/theme/theme.dart';

class ThemeCubit extends Cubit<ThemeData> {
  static const String _themeKey = 'isDarkMode';
  ThemeCubit() : super(_getInitialTheme());
  static ThemeData _getInitialTheme() {
    final box = Hive.box(Constants.settingsBox);
    final bool isDarkMode = box.get(_themeKey, defaultValue: true) as bool;
    return isDarkMode ? AppTheme.darkThemeMode : AppTheme.lightThemeMode;
  }

  void toggleTheme() {
    final newTheme = (state == AppTheme.darkThemeMode)
        ? AppTheme.lightThemeMode
        : AppTheme.darkThemeMode;

    emit(newTheme);

    final box = Hive.box(Constants.settingsBox);
    box.put(_themeKey, newTheme == AppTheme.darkThemeMode);
  }
}
