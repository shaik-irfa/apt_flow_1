import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/profile_model.dart';

/// Reusable grid item tile widget for family members matching Figma layout.
class FamilyMemberTile extends StatelessWidget {
  final FamilyMemberModel member;

  const FamilyMemberTile({
    super.key,
    required this.member,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F8FE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE2ECFA),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Soft Light Blue Avatar Circle
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: Color(0xFFD0E8FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              size: 34,
              color: Color(0xFF8BBCE8),
            ),
          ),
          const SizedBox(height: 10),
          // Name
          Text(
            member.name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.brandBlueEnd,
            ),
          ),
          const SizedBox(height: 2),
          // Relation
          Text(
            member.relation,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
