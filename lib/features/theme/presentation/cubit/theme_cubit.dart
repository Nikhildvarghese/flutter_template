import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_theme_usecase.dart';
import '../../domain/usecases/set_theme_usecase.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final GetThemeUseCase getThemeUseCase;
  final SetThemeUseCase setThemeUseCase;

  ThemeCubit({
    required this.getThemeUseCase,
    required this.setThemeUseCase,
  }) : super(ThemeMode.system) {
    loadTheme();
  }

  Future<void> loadTheme() async {
    final theme = await getThemeUseCase();
    emit(theme);
  }

  Future<void> setTheme(ThemeMode mode) async {
    await setThemeUseCase(mode);
    emit(mode);
  }
}
