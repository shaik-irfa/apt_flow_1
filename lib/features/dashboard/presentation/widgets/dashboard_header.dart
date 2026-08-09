import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';

/// Header widget for the Dashboard screen matching Figma layout.
class DashboardHeader extends StatelessWidget {
  final String userName;
  final String userRole;
  final String flatNumber;
  final VoidCallback? onNotificationTap;

  const DashboardHeader({
    super.key,
    this.userName = 'Subba Reddy Patlola',
    this.userRole = 'Owner',
    this.flatNumber = '#101',
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;


    return Container(
      width: double.infinity,
      height: size.height * 0.23,
      decoration: const BoxDecoration(
        color: AppColors.brandDarkBlue,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Notification Bell Icon Top Right
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // User Profile Avatar Circle
                    Container(
                      width: 68,
                      height: 68,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD0E8FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 46,
                        color: Color(0xFF8BBCE8),
                      ),
                    ),
                    IconButton(
                      onPressed: onNotificationTap ??
                          () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Notifications coming soon',
                                  style: GoogleFonts.poppins(),
                                ),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                      icon: const Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // User Full Name
                Text(
                  userName,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),

                // Role Badges: "Owner" & "# 101"
                Row(
                  children: <Widget>[
                    _BadgePill(label: userRole),
                    const SizedBox(width: 8),
                    _BadgePill(label: flatNumber),
                  ],
                ),
              ],
            ),
          ),
        ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  final String label;

  const _BadgePill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
