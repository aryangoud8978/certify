import 'package:cloud_firestore/cloud_firestore.dart';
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
    await Future<void>.delayed(
      const Duration(milliseconds: 1800),
    );

    if (!context.mounted) {
      return;
    }

    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      Navigator.of(
        context,
      ).pushReplacementNamed(
        AppRoutes.onboarding,
      );
      return;
    }

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      final role = userDoc.data()?['role'];

      if (!context.mounted) {
        return;
      }

      if (role == 'admin') {
        Navigator.of(
          context,
        ).pushReplacementNamed(
          AppRoutes.adminDashboard,
        );
      } else {
        Navigator.of(
          context,
        ).pushReplacementNamed(
          AppRoutes.studentDashboard,
        );
      }
    } catch (e) {
      if (!context.mounted) {
        return;
      }

      Navigator.of(
        context,
      ).pushReplacementNamed(
        AppRoutes.onboarding,
      );
    }
  }
}