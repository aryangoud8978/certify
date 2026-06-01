import 'package:flutter/material.dart';

import '../../../app/app_routes.dart';
import '../controllers/register_controller.dart';
import 'widgets/google_login_button.dart';
import 'widgets/login_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late final RegisterController _controller;

  @override
  void initState() {
    super.initState();
    _controller = RegisterController()..addListener(_onControllerChanged);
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

  Future<void> _createAccount() async {
    final account = await _controller.createAccount();

    if (!mounted) {
      return;
    }

    if (account == null) {
      final message = _controller.errorMessage;

      if (message != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }

      return;
    }

    Navigator.pushReplacementNamed(
      context,
      AppRoutes.studentDashboard,
    );
  }

  Future<void> _continueWithGoogle() async {
    await _controller.continueWithGoogle();

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google signup will connect to Firebase')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _RegisterHeader(),
                  const SizedBox(height: 28),
                  const _StudentOnlyNotice(),
                  const SizedBox(height: 18),
                  Form(
                    key: _controller.formKey,
                    child: Column(
                      children: [
                        LoginTextField(
                          controller: _controller.fullNameController,
                          label: 'Full name',
                          hintText: 'Enter your name',
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.person_outline,
                          validator: _controller.validateFullName,
                        ),
                        const SizedBox(height: 16),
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
                          hintText: 'Create password',
                          obscureText: !_controller.isPasswordVisible,
                          textInputAction: TextInputAction.next,
                          prefixIcon: Icons.lock_outline,
                          validator: _controller.validatePassword,
                          suffixIcon: IconButton(
                            tooltip: _controller.isPasswordVisible
                                ? 'Hide password'
                                : 'Show password',
                            onPressed: _controller.togglePasswordVisibility,
                            icon: Icon(
                              _controller.isPasswordVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        LoginTextField(
                          controller: _controller.confirmPasswordController,
                          label: 'Confirm password',
                          hintText: 'Repeat password',
                          obscureText: !_controller.isConfirmPasswordVisible,
                          textInputAction: TextInputAction.done,
                          prefixIcon: Icons.lock_reset_outlined,
                          validator: _controller.validateConfirmPassword,
                          suffixIcon: IconButton(
                            tooltip: _controller.isConfirmPasswordVisible
                                ? 'Hide password'
                                : 'Show password',
                            onPressed:
                            _controller.toggleConfirmPasswordVisibility,
                            icon: Icon(
                              _controller.isConfirmPasswordVisible
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  FilledButton(
                    onPressed: _controller.isLoading ? null : _createAccount,
                    child: _controller.isLoading
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                        : const Text('Create account'),
                  ),
                  const SizedBox(height: 14),
                  GoogleLoginButton(
                    label: 'Continue with Google',
                    isLoading: _controller.isLoading,
                    onPressed: _continueWithGoogle,
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: _controller.isLoading
                        ? null
                        : () => _controller.openAdminAccessRequest(context),
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    label: const Text('Request admin access'),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Already registered?'),
                      TextButton(
                        onPressed: _controller.isLoading
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: const Text('Login'),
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

class _RegisterHeader extends StatelessWidget {
  const _RegisterHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.person_add_alt_1_outlined,
            color: Colors.white,
            size: 34,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Create your account',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: const Color(0xFF0F172A),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Student accounts can be created directly',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}

class _StudentOnlyNotice extends StatelessWidget {
  const _StudentOnlyNotice();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Row(
        children: [
          const Icon(Icons.school_outlined, color: Color(0xFF2563EB)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'This form creates a student account. Colleges and companies must request approval.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF1E3A8A),
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}