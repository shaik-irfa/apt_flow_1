import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/resident_model.dart';
import 'widgets/resident_tile.dart';

/// Residents screen displaying association residents matching Figma design.
class ResidentsScreen extends StatelessWidget {
  final List<ResidentModel> residents;

  const ResidentsScreen({
    super.key,
    this.residents = ResidentModel.defaultResidents,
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
          'Residents',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView.builder(
        itemCount: residents.length,
        itemBuilder: (BuildContext context, int index) {
          return ResidentTile(resident: residents[index]);
        },
      ),
    );
  }
}
