import 'package:flutter_template/core/constants/app_constants.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(AppConstants.emailRegex).hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }
    if (!RegExp(AppConstants.usernameRegex).hasMatch(value)) {
      return 'Username must be 3-20 characters (letters, numbers, _)';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!RegExp(AppConstants.passwordRegex).hasMatch(value)) {
      return 'Password must be at least 8 characters with letters and numbers';
    }
    return null;
  }
}
