import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/dashboard_item_model.dart';

/// Reusable grid item tile widget for Dashboard categories matching Figma design.
class DashboardGridItem extends StatelessWidget {
  final DashboardItemModel item;

  const DashboardGridItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (item.routePath != null) {
          context.push(item.routePath!);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${item.title} section coming soon',
                style: GoogleFonts.poppins(),
              ),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 60, // Exact card width 60
            height: 60, // Exact card height 60
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F7), // Exact card background #F7F7F7
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFE8E8E8), // Exact card border #E8E8E8
                width: 1,
              ),
            ),
            child: Icon(
              item.icon,
              color: AppColors.brandDarkBlue, // Primary icon color #001E75
              size: 26,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            textAlign: TextAlign.center,
            maxLines: 2, // Allow wrapping to prevent clipping/overflows
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500, // Poppins w500
              color: const Color(0xFF0B1F65), // Figma dark blue text color
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
