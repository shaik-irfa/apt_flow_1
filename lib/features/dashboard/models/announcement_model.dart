import 'package:flutter/material.dart';

/// Data model representing an announcement card.
class AnnouncementModel {
  final String text;
  final IconData icon;

  const AnnouncementModel({
    required this.text,
    this.icon = Icons.campaign_outlined,
  });

  static const List<AnnouncementModel> defaultAnnouncements = <AnnouncementModel>[
    AnnouncementModel(
      text:
          'Prior to joining company, she spent years at infosys, where he held a wide joining company, she spent 20+ years Infosys, where he held a wide',
      icon: Icons.campaign_outlined,
    ),
    AnnouncementModel(
      text:
          'Water tank cleaning scheduled for Wednesday 05 Aug 2026. Please store adequate water for household needs.',
      icon: Icons.water_drop_outlined,
    ),
    AnnouncementModel(
      text:
          'Annual General Body Meeting will be held on Sunday at 10:00 AM in the Community Hall.',
      icon: Icons.groups_outlined,
    ),
  ];
}
