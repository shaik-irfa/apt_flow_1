import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Reusable circular action button with white outlined border and custom chevron SVG matching Figma design.
class CircularNextButton extends StatelessWidget {
  final VoidCallback onPressed;

  const CircularNextButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      customBorder: const CircleBorder(),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          color: Colors.transparent,
        ),
        child: Center(
          child: Padding(
            // Slight horizontal offset to visually center the chevron in the circle
            padding: const EdgeInsets.only(left: 3.0),
            child: SvgPicture.asset(
              'assets/svgs/onboarding_next.svg',
              width: 18,
              height: 28,
              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
        ),
      ),
    );
  }
}
