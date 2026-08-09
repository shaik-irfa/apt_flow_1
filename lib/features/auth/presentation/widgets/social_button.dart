import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

enum SocialType { google, apple }

/// Reusable circular social sign-in button matching Figma design.
class SocialButton extends StatelessWidget {
  final SocialType type;
  final VoidCallback onPressed;

  const SocialButton({
    super.key,
    required this.type,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.brandDarkBlue,
          width: 1.5,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Center(
            child: type == SocialType.google
                ? const _GoogleIcon()
                : const _AppleIcon(),
          ),
        ),
      ),
    );
  }
}

/// Google "G" logo vector painter
class _GoogleIcon extends StatelessWidget {
  const _GoogleIcon();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        painter: _GoogleLogoPainter(),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;

    // Blue segment
    final Paint bluePaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    // Red segment
    final Paint redPaint = Paint()
      ..color = const Color(0xFFEA4335)
      ..style = PaintingStyle.fill;
    // Yellow segment
    final Paint yellowPaint = Paint()
      ..color = const Color(0xFFFBBC05)
      ..style = PaintingStyle.fill;
    // Green segment
    final Paint greenPaint = Paint()
      ..color = const Color(0xFF34A853)
      ..style = PaintingStyle.fill;

    final Rect rect = Rect.fromCircle(center: Offset(cx, cy), radius: cx);

    canvas.drawArc(rect, -0.4, 1.8, true, redPaint);
    canvas.drawArc(rect, 1.4, 1.2, true, yellowPaint);
    canvas.drawArc(rect, 2.6, 1.2, true, greenPaint);
    canvas.drawArc(rect, 3.8, 1.8, true, bluePaint);

    // Inner white mask circle
    final Paint whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), cx * 0.55, whitePaint);

    // Horizontal bar for 'G'
    final Path barPath = Path()
      ..addRect(Rect.fromLTRB(cx, cy - (size.height * 0.12), size.width, cy + (size.height * 0.12)));
    canvas.drawPath(barPath, bluePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Apple logo vector painter
class _AppleIcon extends StatelessWidget {
  const _AppleIcon();

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.apple,
      color: Colors.black,
      size: 28,
    );
  }
}
