import 'package:hive/hive.dart';

class HiveManager {
  /// Save or update a value in a box
  static Future<void> put<T>(String boxName, dynamic key, T value) async {
    final box = await Hive.openBox<T>(boxName);
    await box.put(key, value);
  }

  /// Retrieve a value
  static Future<T?> get<T>(String boxName, dynamic key) async {
    final box = await Hive.openBox<T>(boxName);
    return box.get(key);
  }

  /// Retrieve all values
  static Future<List<T>> getAll<T>(String boxName) async {
    final box = await Hive.openBox<T>(boxName);
    return box.values.toList().cast<T>();
  }

  /// Delete a value
  static Future<void> delete<T>(String boxName, dynamic key) async {
    final box = await Hive.openBox<T>(boxName);
    await box.delete(key);
  }

  /// Clear entire box
  static Future<void> clear<T>(String boxName) async {
    final box = await Hive.openBox<T>(boxName);
    await box.clear();
  }
}
