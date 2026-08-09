import 'package:flutter/material.dart';

/// Data model representing an onboarding screen item.
class OnboardingModel {
  final String title;
  final String description;
  final IconData icon;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.icon,
  });

  /// Pre-defined onboarding items matching the exact Figma design.
  static const List<OnboardingModel> items = <OnboardingModel>[
    OnboardingModel(
      title: 'Trusted by Residents,\nLoved by Management\nCommittees',
      description: 'Trusted by Residents, Loved\nby Management Committees',
      icon: Icons.shield_outlined,
    ),
    OnboardingModel(
      title: 'Empowering Apartment\nCommunities with Simpler\nEveryday Management',
      description: 'Empowering Apartment Communities\nwith Simpler Everyday Management',
      icon: Icons.people_outline,
    ),
    OnboardingModel(
      title: 'Navigate Every\nApartment Task with\nEase & Confidence',
      description: 'Navigate Every Apartment Task\nwith Ease & Confidence',
      icon: Icons.check_circle_outline,
    ),
  ];
}
