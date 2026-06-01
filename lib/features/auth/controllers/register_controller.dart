import 'package:flutter/material.dart';

import '../../../app/app_routes.dart';
import '../models/register_form_model.dart';
import '../models/student_user_model.dart';
import '../services/auth_service.dart';

class RegisterController extends ChangeNotifier {
  RegisterController({AuthService authService = const AuthService()})
    : _authService = authService;

  final AuthService _authService;

  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isLoading = false;
  String? errorMessage;

  String? validateFullName(String? value) {
    final fullName = value?.trim() ?? '';

    if (fullName.isEmpty) {
      return 'Enter your full name';
    }

    if (fullName.length < 3) {
      return 'Name must be at least 3 characters';
    }

    return null;
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Enter your email';
    }

    final isValidEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!isValidEmail) {
      return 'Enter a valid email';
    }

    return null;
  }

  String? validatePassword(String? value) {
    final password = value ?? '';

    if (password.isEmpty) {
      return 'Create a password';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    final confirmPassword = value ?? '';

    if (confirmPassword.isEmpty) {
      return 'Confirm your password';
    }

    if (confirmPassword != passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }

  Future<StudentUserModel?> createAccount() async {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return null;
    }

    errorMessage = null;
    _setLoading(true);

    try {
      final form = RegisterFormModel(
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        role: 'Student',
        password: passwordController.text,
      );

      return await _authService.registerStudent(form);
    } on AuthServiceException catch (error) {
      errorMessage = error.message;
      return null;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> continueWithGoogle() async {
    _setLoading(true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _setLoading(false);
  }

  void openAdminAccessRequest(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.adminAccessRequest);
  }

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
