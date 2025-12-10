import 'dart:async';
import 'models.dart';

class AuthRepository {
  Future<User> login({required String email, required String password}) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == "test@example.com" && password == "123456") {
      return User(email: email);
    } else {
      throw Exception("Invalid email or password");
    }
  }
}
