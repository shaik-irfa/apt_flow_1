import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_colors.dart';

/// Splash Screen matching the exact visual layout from the APTFLOW Figma design (Screen 01).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startNavigationTimer();
  }

  void _startNavigationTimer() {
    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.go('/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double hScale = size.height / 953.0;

    return Scaffold(
      backgroundColor: AppColors.brandDarkBlue,
      body: Stack(
        children: [
          // APTFLOW Logo (SVG)
          Positioned(
            left: 0,
            right: 0,
            top: (456.0 * hScale) - 31.5, // Center Y: 456.0, Height: 63
            child: Center(
              child: SvgPicture.asset(
                'assets/svgs/aptflow_logo.svg',
                width: 271,
                height: 63,
                fit: BoxFit.contain,
              ),
            ),
          ),
          // Domain Text
          Positioned(
            left: 0,
            right: 0,
            top: (582.5 * hScale) - 9.0, // Center Y: 582.5, Height: 18
            child: Center(
              child: Text(
                'aptflow.in',
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          // Footer Group
          Positioned(
            left: 0,
            right: 0,
            top: (880.5 * hScale) - 20.0, // Center Y: 880.5, Height: 40
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'A venture of',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                SvgPicture.asset(
                  'assets/svgs/bnw_logo.svg',
                  width: 96,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
