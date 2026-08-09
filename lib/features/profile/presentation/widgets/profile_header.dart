import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';

/// Reusable profile header widget with gradient banner, avatar, user details, and category tabs matching Figma.
class ProfileHeader extends StatelessWidget {
  final String userName;
  final String userDesignation;
  final int selectedTabIndex;
  final ValueChanged<int> onTabSelected;

  const ProfileHeader({
    super.key,
    this.userName = 'Subba Reddy Patiola',
    this.userDesignation = 'Project Manager, Deloitte',
    required this.selectedTabIndex,
    required this.onTabSelected,
  });

  static const List<String> tabs = <String>[
    'Details',
    'Family',
    'Emergency',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        // Top Gradient Banner with Back Button & Title
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: <Widget>[
            Container(
              height: 140,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.brandGradient,
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(
                          Icons.chevron_left,
                          color: Colors.white,
                          size: 30,
                        ),
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/dashboard');
                          }
                        },
                      ),
                      Text(
                        'My Profile',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Overlapping User Avatar Circle
            Positioned(
              bottom: -32,
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFFD0E8FF),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(
                  Icons.person,
                  size: 48,
                  color: Color(0xFF8BBCE8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),

        // User Name
        Text(
          userName,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        const SizedBox(height: 4),

        // User Designation
        Text(
          userDesignation,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 20),

        // Category Navigation Tabs (Details, Family, Emergency, Other)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(tabs.length, (int index) {
            final bool isSelected = index == selectedTabIndex;
            return GestureDetector(
              onTap: () => onTabSelected(index),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandBlueEnd
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tabs[index],
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
