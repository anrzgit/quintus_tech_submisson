import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/theme/theme.dart';

class ThemeCubit extends Cubit<ThemeData> {
  ThemeCubit() : super(AppTheme.darkThemeMode);

  void toggleTheme() {
    if (state == AppTheme.darkThemeMode) {
      emit(AppTheme.lightThemeMode);
    } else {
      emit(AppTheme.darkThemeMode);
    }
  }
}
