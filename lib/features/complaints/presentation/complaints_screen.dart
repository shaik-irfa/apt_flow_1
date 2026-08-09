import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/complaint_model.dart';
import 'widgets/complaint_tile.dart';

/// Complaints list screen matching Figma design.
class ComplaintsScreen extends StatelessWidget {
  final List<ComplaintModel> complaints;

  const ComplaintsScreen({
    super.key,
    this.complaints = ComplaintModel.defaultComplaints,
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
          'Complaints',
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
                context.push('/add-complaint');
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: complaints.length,
        itemBuilder: (BuildContext context, int index) {
          final ComplaintModel complaint = complaints[index];
          return ComplaintTile(
            complaint: complaint,
            onTap: () {
              context.push('/complaint-detail', extra: complaint);
            },
          );
        },
      ),
    );
  }
}
