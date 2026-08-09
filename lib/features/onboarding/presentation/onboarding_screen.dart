import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/onboarding_model.dart';
import 'widgets/circular_next_button.dart';
import 'widgets/onboarding_page.dart';

/// Onboarding screen managing PageView, page state transitions, and navigation matching Figma design.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed() {
    if (_currentPage < OnboardingModel.items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double hScale = size.height / 953.0;
    final List<OnboardingModel> items = OnboardingModel.items;

    return Scaffold(
      backgroundColor: AppColors.brandDarkBlue,
      body: Stack(
        children: <Widget>[
          // Page View displaying current onboarding item texts
          Positioned.fill(
            child: PageView.builder(
              controller: _pageController,
              itemCount: items.length,
              onPageChanged: (int index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (BuildContext context, int index) {
                return OnboardingPage(item: items[index]);
              },
            ),
          ),
          // Circular Next Button at exact coordinates
          Positioned(
            left: 0,
            right: 0,
            top: (580.5 * hScale) - 35.0, // Center Y: 580.5, Height: 70
            child: Center(
              child: CircularNextButton(
                onPressed: _onNextPressed,
              ),
            ),
          ),
          // Skip Button at exact coordinates (only visible on pages 1 and 2)
          Positioned(
            left: 0,
            right: 0,
            top: (767.0 * hScale) - 20.0, // Center Y: 767.0, Height: ~40 (with padding/button bounds)
            child: Center(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _currentPage < items.length - 1 ? 1.0 : 0.0,
                child: IgnorePointer(
                  ignoring: _currentPage == items.length - 1,
                  child: TextButton(
                    onPressed: _navigateToLogin,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: Text(
                      'Skip',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
