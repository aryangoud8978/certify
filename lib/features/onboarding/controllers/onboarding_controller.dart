import 'package:flutter/material.dart';

import '../../../app/app_routes.dart';
import '../models/onboarding_page_model.dart';

class OnboardingController extends ChangeNotifier {
  OnboardingController();

  final PageController pageController = PageController();

  final List<OnboardingPageModel> pages = const [
    OnboardingPageModel(
      title: 'Trusted digital certificates',
      description:
          'Issue academic certificates in a secure flow built for colleges, students, and companies.',
      icon: Icons.workspace_premium_outlined,
      color: Color(0xFF0F766E),
    ),
    OnboardingPageModel(
      title: 'QR access for students',
      description:
          'Students can present a certificate QR code when they apply for internships, jobs, or higher studies.',
      icon: Icons.qr_code_2_outlined,
      color: Color(0xFF2563EB),
    ),
    OnboardingPageModel(
      title: 'Fast verification',
      description:
          'Companies can check whether a certificate is valid before moving ahead with hiring.',
      icon: Icons.verified_user_outlined,
      color: Color(0xFF9333EA),
    ),
  ];

  int currentPage = 0;

  bool get isLastPage => currentPage == pages.length - 1;

  void updatePage(int index) {
    currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (isLastPage) {
      return;
    }

    pageController.nextPage(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void skipToLastPage() {
    pageController.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void openLogin(BuildContext context) {
    Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
