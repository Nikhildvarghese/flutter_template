import 'package:flutter/material.dart';
import '../repositories/theme_repository.dart';

class SetThemeUseCase {
  final ThemeRepository repository;

  SetThemeUseCase(this.repository);

  Future<void> call(ThemeMode mode) => repository.setThemeMode(mode);
}
