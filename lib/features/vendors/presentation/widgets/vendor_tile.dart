import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/vendor_model.dart';

/// Reusable vendor list item tile widget matching Figma design.
class VendorTile extends StatelessWidget {
  final VendorModel vendor;
  final VoidCallback onWhatsAppTap;
  final VoidCallback onCallTap;
  final VoidCallback onEditTap;

  const VendorTile({
    super.key,
    required this.vendor,
    required this.onWhatsAppTap,
    required this.onCallTap,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          const SizedBox(width: 14),
          // Vendor Name & Profession Subtext
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  vendor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.brandBlueEnd,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  vendor.profession,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // WhatsApp Circle Button (Green)
          _ActionButton(
            backgroundColor: const Color(0xFF25D366),
            icon: Icons.chat,
            onTap: onWhatsAppTap,
          ),
          const SizedBox(width: 8),
          // Call Circle Button (Dark Blue)
          _ActionButton(
            backgroundColor: AppColors.brandBlueEnd,
            icon: Icons.phone,
            onTap: onCallTap,
          ),
          const SizedBox(width: 8),
          // Edit Circle Button (Grey Pencil)
          _ActionButton(
            backgroundColor: const Color(0xFF757575),
            icon: Icons.edit,
            onTap: onEditTap,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final Color backgroundColor;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({
    required this.backgroundColor,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 16,
        ),
      ),
    );
  }
}
