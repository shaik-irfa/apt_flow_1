import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/resident_model.dart';

/// Reusable list item tile for the Residents screen matching Figma layout.
class ResidentTile extends StatelessWidget {
  final ResidentModel resident;
  final VoidCallback? onTap;

  const ResidentTile({
    super.key,
    required this.resident,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ??
          () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Details for ${resident.name} coming soon',
                  style: GoogleFonts.poppins(),
                ),
                duration: const Duration(seconds: 1),
              ),
            );
          },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.divider,
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: <Widget>[
            // Soft Light Blue Avatar Circle
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFD0E8FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                size: 28,
                color: Color(0xFF8BBCE8),
              ),
            ),
            const SizedBox(width: 16),
            // Flat Number - Name Text
            Expanded(
              child: Text(
                resident.displayName,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brandBlueEnd,
                ),
              ),
            ),
            // Right Chevron Arrow
            const Icon(
              Icons.chevron_right,
              color: AppColors.brandBlueStart,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
