import 'package:flutter_template/features/auth/domain/entities/user.dart';

class UserModel extends User {
  final String? token; // <-- define token here

  UserModel({
    required String id,
    required String username,
    required String email,
    this.token,
  }) : super(id: id, username: username, email: email, token: token);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? json['_id'])?.toString() ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      token: json['token']?.toString(), // safely convert to String
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'token': token,
    };
  }
}
