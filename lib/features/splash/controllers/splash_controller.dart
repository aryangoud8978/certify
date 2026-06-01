import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../app/app_routes.dart';
import '../models/splash_model.dart';

class SplashController {
  const SplashController();

  SplashModel get splashData {
    return const SplashModel(
      appName: 'Certify',
      tagline: 'Secure certificate verification',
      icon: Icons.verified_outlined,
    );
  }

  Future<void> openNextScreen(BuildContext context) async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));

    if (!context.mounted) {
      return;
    }

    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser != null) {
      Navigator.of(
        context,
      ).pushReplacementNamed(AppRoutes.studentDashboard);
      return;
    }

    Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
  }
}