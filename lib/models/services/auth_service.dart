import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../user_model.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  Future<bool> login(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email == 'test@kanogo.com' && password == 'Password123') {
      final user = UserModel(
        id: '1',
        name: 'Chundung Zong',
        email: email,
        phone: '+234 98760587',
        balance: 2450.0,
        favoriteStops: ['Terminus', 'British Junction'],
      );

      await _saveUser(user);
      await _saveToken('mock_jwt_token_12345');

      return true;
    }

    return false;
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Mock registration
    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      phone: phone,
      balance: 0.0,
    );

    await _saveUser(user);
    return true;
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: _tokenKey);
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);

    if (userJson != null) {
      return UserModel.fromJson(json.decode(userJson));
    }

    return null;
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }

  Future<void> _saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toJson()));
  }

  Future<void> _saveToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  Future<bool> updateUser(UserModel user) async {
    await _saveUser(user);
    return true;
  }

  Future<bool> changePassword(String oldPassword, String newPassword) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  Future<bool> requestPasswordReset(String email) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  Future<bool> verifyOTP(String phone, String otp) async {
    // Simulate verification
    await Future.delayed(const Duration(seconds: 2));
    return otp.length == 4;
  }
}
