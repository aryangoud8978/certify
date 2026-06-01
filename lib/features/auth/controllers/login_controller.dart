import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../app/app_routes.dart';
import '../services/auth_service.dart';

class LoginController extends ChangeNotifier {
  LoginController({AuthService authService = const AuthService()})
      : _authService = authService;

  final AuthService _authService;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isLoading = false;
  String? errorMessage;

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Enter your email';
    }

    final isValidEmail = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(email);

    if (!isValidEmail) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? validatePassword(String? value) {
    final password = value ?? '';

    if (password.isEmpty) {
      return 'Enter your password';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  Future<User?> loginWithEmail() async {
    final isValid = formKey.currentState?.validate() ?? false;

    if (!isValid) {
      return null;
    }

    errorMessage = null;
    _setLoading(true);

    try {
      return await _authService.loginStudent(
        email: emailController.text.trim(),
        password: passwordController.text,
      );
    } on AuthServiceException catch (error) {
      errorMessage = error.message;
      return null;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loginWithGoogle() async {
    errorMessage = 'Google Sign-In not implemented yet.';
    notifyListeners();
  }

  void openRegister(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.register);
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}