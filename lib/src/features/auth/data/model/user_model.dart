import 'package:auth_app_clean_architecture/src/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.username,
    required super.email,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      username: json['username'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'username': username, 'email': email, 'role': role};
  }
}
