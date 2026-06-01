import 'package:flutter/material.dart';

import '../../models/splash_model.dart';

class SplashBrand extends StatelessWidget {
  const SplashBrand({super.key, required this.data});

  final SplashModel data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Color(0x260F766E),
                blurRadius: 28,
                offset: Offset(0, 14),
              ),
            ],
          ),
          child: Icon(data.icon, color: Colors.white, size: 48),
        ),
        const SizedBox(height: 22),
        Text(
          data.appName,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: const Color(0xFF0F172A),
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          data.tagline,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: const Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
