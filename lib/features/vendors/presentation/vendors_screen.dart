import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/vendor_model.dart';
import 'widgets/vendor_tile.dart';

/// Vendors list screen matching Figma design.
class VendorsScreen extends StatelessWidget {
  final List<VendorModel> vendors;

  const VendorsScreen({
    super.key,
    this.vendors = VendorModel.defaultVendors,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      bottomNavigationBar: const AppBottomNavigation(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left,
            color: AppColors.brandBlueEnd,
            size: 30,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Vendors',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        centerTitle: false,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const Icon(
                Icons.add_circle_outline,
                color: AppColors.brandBlueStart,
                size: 28,
              ),
              onPressed: () {
                context.push('/add-vendor');
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: vendors.length,
        itemBuilder: (BuildContext context, int index) {
          final VendorModel vendor = vendors[index];
          return VendorTile(
            vendor: vendor,
            onWhatsAppTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Opening WhatsApp for ${vendor.name}',
                    style: GoogleFonts.poppins(),
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            onCallTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Calling ${vendor.name} (${vendor.mobileNumber})',
                    style: GoogleFonts.poppins(),
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            onEditTap: () {
              context.push('/edit-vendor', extra: vendor);
            },
          );
        },
      ),
    );
  }
}
