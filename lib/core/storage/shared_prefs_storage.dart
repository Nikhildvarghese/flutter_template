// import 'package:flutter_template/core/storage/local_storage.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SharedPrefsStorage implements LocalStorage {
//   final SharedPreferences sharedPreferences;

//   SharedPrefsStorage(this.sharedPreferences);

//   @override
//   Future<void> save(String key, dynamic value) async {
//     if (value is String) {
//       await sharedPreferences.setString(key, value);
//     } else if (value is int) {
//       await sharedPreferences.setInt(key, value);
//     } else if (value is double) {
//       await sharedPreferences.setDouble(key, value);
//     } else if (value is bool) {
//       await sharedPreferences.setBool(key, value);
//     } else if (value is List<String>) {
//       await sharedPreferences.setStringList(key, value);
//     } else {
//       throw Exception('Unsupported type: ${value.runtimeType}');
//     }
//   }

//   @override
//   Future<dynamic> get(String key) async {
//     return sharedPreferences.get(key);
//   }

//   @override
//   Future<void> delete(String key) async {
//     await sharedPreferences.remove(key);
//   }

//   @override
//   Future<void> clear() async {
//     await sharedPreferences.clear();
//   }
// }
