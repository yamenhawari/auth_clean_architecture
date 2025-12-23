import 'dart:convert';
import 'package:auth_app_clean_architecture/src/core/errors/exeptions.dart';
import 'package:auth_app_clean_architecture/src/features/auth/data/model/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

abstract class AuthRemoteDataSource {
  Future<UserModel> signUp(String username, String email, String password);
  Future<UserModel> signIn(String email, String password);
  Future<Unit> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final String _baseUrl = "http://localhost/coursephp/";
  final String _apiKey = 'YOUR_SECRET_API_KEY';

  @override
  Future<UserModel> signIn(String email, String password) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/auth/login.php"),
      body: {'email': email, 'password': password},
      headers: {"Authorization": "Bearer $_apiKey"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['status'] == 'success' && data['user'] != null) {
        return UserModel.fromJson(data['user']);
      } else {
        throw FormatException('Missing user object in response');
      }
    } else {
      throw ServerException();
    }
  }

  @override
  Future<UserModel> signUp(
    String username,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/auth/signup.php"),
      body: {'username': username, 'email': email, 'password': password},
      headers: {"Authorization": "Bearer $_apiKey"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['status'] == 'success' && data['user'] != null) {
        return UserModel.fromJson(data['user']);
      } else {
        throw FormatException('Missing user object in response');
      }
    } else {
      throw ServerException();
    }
  }

  @override
  Future<Unit> signOut() async {
    await Future.delayed(const Duration(seconds: 1));
    return unit;
  }
}
