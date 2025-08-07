import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_template/features/theme/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final _storage = const FlutterSecureStorage();
  static const _key = 'theme_mode';

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await _storage.write(key: _key, value: mode.name);
  }

  @override
  Future<ThemeMode> getThemeMode() async {
    final value = await _storage.read(key: _key);
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
