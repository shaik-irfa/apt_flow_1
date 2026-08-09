import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/onboarding_model.dart';

/// Reusable onboarding page layout widget.
/// Renders bold headline and body description matching Figma design using absolute coordinate scaling.
class OnboardingPage extends StatelessWidget {
  final OnboardingModel item;

  const OnboardingPage({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double hScale = size.height / 953.0;

    return Stack(
      children: <Widget>[
        // Headline Title
        Positioned(
          left: 28,
          right: 28,
          top: (379.5 * hScale) - 44.0, // Center Y: 379.5, Height: 88
          child: Text(
            item.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
              height: 1.35,
            ),
          ),
        ),
        // Body Description
        Positioned(
          left: 28,
          right: 28,
          top: (479.5 * hScale) - 19.0, // Center Y: 479.5, Height: 38
          child: Text(
            item.description,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
