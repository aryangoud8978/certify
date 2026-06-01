import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../app/app_routes.dart';
import '../controllers/login_controller.dart';
import 'widgets/google_login_button.dart';
import 'widgets/login_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginController _controller;

  @override
  void initState() {
    super.initState();
    _controller = LoginController()..addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onControllerChanged)
      ..dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    setState(() {});
  }

  Future<void> _loginWithEmail() async {
    final user = await _controller.loginWithEmail();

    if (!mounted) return;

    if (user == null) {
      if (_controller.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_controller.errorMessage!)),
        );
      }
      return;
    }

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final role = userDoc.data()?['role'];

      if (!mounted) return;

      if (role == 'admin') {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.adminDashboard,
        );
      } else {
        Navigator.pushReplacementNamed(
          context,
          AppRoutes.studentDashboard,
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load user profile: $e',
          ),
        ),
      );
    }
  }

  Future<void> _loginWithGoogle() async {
    await _controller.loginWithGoogle();

    if (!mounted) return;

    if (_controller.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_controller.errorMessage!)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _LoginHeader(),
                  const SizedBox(height: 32),
                  Form(
                    key: _controller.formKey,
                    child: Column(
                      children: [
                        LoginTextField(
                          controller: _controller.emailController,
                          label: 'Email',
                          hintText: 'name@example.com',
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.mail_outline,
                          validator: _controller.validateEmail,
                        ),
                        const SizedBox(height: 16),
                        LoginTextField(
                          controller: _controller.passwordController,
                          label: 'Password',
                          hintText: 'Enter password',
                          obscureText:
                          !_controller.isPasswordVisible,
                          textInputAction: TextInputAction.done,
                          prefixIcon: Icons.lock_outline,
                          validator:
                          _controller.validatePassword,
                          suffixIcon: IconButton(
                            onPressed: _controller
                                .togglePasswordVisibility,
                            icon: Icon(
                              _controller.isPasswordVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Forgot password?',
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _controller.isLoading
                        ? null
                        : _loginWithEmail,
                    child: _controller.isLoading
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2.5,
                      ),
                    )
                        : const Text('Login'),
                  ),
                  const SizedBox(height: 14),
                  GoogleLoginButton(
                    isLoading: _controller.isLoading,
                    onPressed: _loginWithGoogle,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      const Text('New to Certify?'),
                      TextButton(
                        onPressed: () => _controller
                            .openRegister(context),
                        child: const Text(
                          'Create account',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius:
            BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.verified_outlined,
            color: Colors.white,
            size: 34,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Welcome Back',
          style:
          theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Login to continue',
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}