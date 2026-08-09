import 'package:flutter/material.dart';


import '../../shared/widgets/app_bottom_navigation.dart';
import 'models/dashboard_item_model.dart';
import 'presentation/widgets/announcement_card.dart';
import 'presentation/widgets/dashboard_header.dart';
import 'presentation/widgets/dashboard_section.dart';

/// Main Dashboard screen matching Figma design layout.
/// Features scrollable content with header, auto-sliding announcement card, category sections with dividers, and fixed bottom navigation.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const AppBottomNavigation(),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Top Light Blue Section enclosing Header and Announcement
            Container(
              width: double.infinity,
              color: const Color(0xFFE0F2FE), // Exact Figma light blue #E0F2FE
              child: Column(
                children: const <Widget>[
                  DashboardHeader(),
                  SizedBox(height: 20),
                  AnnouncementCard(),
                  SizedBox(height: 20),
                ],
              ),
            ),

            // Category Section 1: APARTMENT / ASSOCIATION
            const DashboardSection(
              title: 'Apartment / Association',
              items: DashboardItemModel.associationItems,
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Divider(
                color: Color(0xFFE5E7EB), // Exact separator #E5E7EB
                thickness: 1,
                height: 1,
              ),
            ),

            // Category Section 2: MY FLAT
            const DashboardSection(
              title: 'My Flat',
              items: DashboardItemModel.myFlatItems,
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Divider(
                color: Color(0xFFE5E7EB), // Exact separator #E5E7EB
                thickness: 1,
                height: 1,
              ),
            ),

            // Category Section 3: ENTERTAINMENT & UTILITIES
            const DashboardSection(
              title: 'Entertainment & Utilities',
              items: DashboardItemModel.entertainmentItems,
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
