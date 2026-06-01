import 'dart:math' as math;

import 'package:flutter/material.dart';

class GoogleLoginButton extends StatelessWidget {
  const GoogleLoginButton({
    super.key,
    this.label = 'Login with Google',
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      child: _GoogleButtonContent(label: label),
    );
  }
}

class _GoogleButtonContent extends StatelessWidget {
  const _GoogleButtonContent({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [const _GoogleMark(), const SizedBox(width: 10), Text(label)],
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(painter: _GoogleMarkPainter()),
    );
  }
}

class _GoogleMarkPainter extends CustomPainter {
  const _GoogleMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.15;
    final rect = Rect.fromLTWH(
      strokeWidth,
      strokeWidth,
      size.width - strokeWidth * 2,
      size.height - strokeWidth * 2,
    );

    Paint arcPaint(Color color) {
      return Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.square;
    }

    canvas
      ..drawArc(
        rect,
        -0.10 * math.pi,
        0.56 * math.pi,
        false,
        arcPaint(const Color(0xFF4285F4)),
      )
      ..drawArc(
        rect,
        0.48 * math.pi,
        0.48 * math.pi,
        false,
        arcPaint(const Color(0xFF34A853)),
      )
      ..drawArc(
        rect,
        0.96 * math.pi,
        0.38 * math.pi,
        false,
        arcPaint(const Color(0xFFFBBC05)),
      )
      ..drawArc(
        rect,
        1.34 * math.pi,
        0.58 * math.pi,
        false,
        arcPaint(const Color(0xFFEA4335)),
      );

    final barPaint = arcPaint(const Color(0xFF4285F4))
      ..strokeCap = StrokeCap.square;
    canvas.drawLine(
      Offset(size.width * 0.52, size.height * 0.50),
      Offset(size.width * 0.88, size.height * 0.50),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
