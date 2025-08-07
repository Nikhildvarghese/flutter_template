import 'package:flutter/material.dart';
import '../repositories/theme_repository.dart';

class GetThemeUseCase {
  final ThemeRepository repository;

  GetThemeUseCase(this.repository);

  Future<ThemeMode> call() => repository.getThemeMode();
}
