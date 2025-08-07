// lib/core/storage/local_storage.dart
abstract class LocalStorage {
  Future<void> save(String key, String value);
  Future<String?> get(String key);
  Future<void> delete(String key);
  Future<void> clear();
}
