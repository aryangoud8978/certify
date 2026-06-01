import 'package:flutter/material.dart';

import '../controllers/onboarding_controller.dart';
import 'widgets/onboarding_indicator.dart';
import 'widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final OnboardingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController()..addListener(_onControllerChanged);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
          child: Column(
            children: [
              _TopBar(controller: _controller),
              Expanded(
                child: PageView.builder(
                  controller: _controller.pageController,
                  itemCount: _controller.pages.length,
                  onPageChanged: _controller.updatePage,
                  itemBuilder: (context, index) {
                    return OnboardingPage(page: _controller.pages[index]);
                  },
                ),
              ),
              OnboardingIndicator(
                count: _controller.pages.length,
                activeIndex: _controller.currentPage,
              ),
              const SizedBox(height: 24),
              _BottomActions(controller: _controller),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _BrandMark(),
        const SizedBox(width: 10),
        Text(
          'Certify',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: const Color(0xFF0F172A),
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: controller.isLastPage ? null : controller.skipToLastPage,
          child: const Text('Skip'),
        ),
      ],
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.verified_outlined, color: Colors.white, size: 22),
    );
  }
}

class _BottomActions extends StatelessWidget {
  const _BottomActions({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: controller.isLastPage
            ? () => controller.openLogin(context)
            : controller.nextPage,
        icon: Icon(
          controller.isLastPage
              ? Icons.check_circle_outline
              : Icons.arrow_forward,
        ),
        label: Text(controller.isLastPage ? 'Continue' : 'Next'),
      ),
    );
  }
}
