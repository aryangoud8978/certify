import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/admin_access/views/admin_access_request_screen.dart';
import '../features/auth/views/login_screen.dart';
import '../features/auth/views/register_screen.dart';
import '../features/onboarding/views/onboarding_screen.dart';
import '../features/splash/views/splash_screen.dart';
import '../features/student_dashboard/views/student_dashboard_screen.dart';
import '../features/admin_dashboard/views/admin_dashboard_screen.dart';
import 'app_routes.dart';

class CertifyApp extends StatelessWidget {
  const CertifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Certify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),

        AppRoutes.onboarding: (context) =>
        const OnboardingScreen(),

        AppRoutes.login: (context) =>
        const LoginScreen(),

        AppRoutes.register: (context) =>
        const RegisterScreen(),

        AppRoutes.adminAccessRequest: (context) =>
        const AdminAccessRequestScreen(),

        AppRoutes.studentDashboard: (context) =>
        const StudentDashboardScreen(),

        AppRoutes.adminDashboard: (context) =>
        const AdminDashboardScreen(),
      },
    );
  }
}