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
    // Split the items into rows of maximum 4 items
    final List<List<DashboardItemModel>> rows = <List<DashboardItemModel>>[];
    for (int i = 0; i < items.length; i += 4) {
      rows.add(
        items.sublist(
          i,
          i + 4 > items.length ? items.length : i + 4,
        ),
      );
    }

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
        const SizedBox(height: 20),
        // 4-Column Row-based Grid to prevent any clipping/overflows
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: rows.map((List<DashboardItemModel> rowItems) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List<Widget>.generate(4, (int index) {
                    if (index < rowItems.length) {
                      return Expanded(
                        child: DashboardGridItem(item: rowItems[index]),
                      );
                    } else {
                      return const Expanded(
                        child: SizedBox.shrink(),
                      );
                    }
                  }),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
