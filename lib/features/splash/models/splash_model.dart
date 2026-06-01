import 'package:flutter/material.dart';

class SplashModel {
  const SplashModel({
    required this.appName,
    required this.tagline,
    required this.icon,
  });

  final String appName;
  final String tagline;
  final IconData icon;
}
