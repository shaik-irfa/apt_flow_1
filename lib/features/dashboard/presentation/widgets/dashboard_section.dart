import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/dashboard_item_model.dart';
import 'dashboard_grid_item.dart';

/// Reusable section widget rendering category header and 4-column grid items dynamically.
class DashboardSection extends StatelessWidget {
  final String title;
  final List<DashboardItemModel> items;

  const DashboardSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        const SizedBox(height: 24),
        // Uppercase Section Title Header
        Text(
          title.toUpperCase(),
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.brandDarkBlue,
          ),
        ),
        const SizedBox(height: 16),
        // 4-Column Grid View
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 16,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (BuildContext context, int index) {
              return DashboardGridItem(item: items[index]);
            },
          ),
        ),
      ],
    );
  }
}
