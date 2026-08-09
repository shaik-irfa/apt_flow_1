import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/profile_model.dart';
import 'widgets/emergency_contact_tile.dart';
import 'widgets/family_member_tile.dart';
import 'widgets/profile_header.dart';

/// Main My Profile screen displaying profile header and 4 tabs matching Figma design.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      bottomNavigationBar: const AppBottomNavigation(),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Profile Banner, Avatar & Category Tab Bar
            ProfileHeader(
              selectedTabIndex: _selectedTabIndex,
              onTabSelected: (int index) {
                setState(() {
                  _selectedTabIndex = index;
                });
              },
            ),

            // Tab View Contents
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: _buildActiveTabContent(),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildDetailsTab();
      case 1:
        return _buildFamilyTab();
      case 2:
        return _buildEmergencyTab();
      case 3:
        return _buildOtherTab();
      default:
        return _buildDetailsTab();
    }
  }

  Widget _buildDetailsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const SizedBox(height: 8),
        Text(
          'Bio & Overview',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Prior to joining company, she spent 20+ years at infosys, where he held a wide range of global leadership roles, from products to services, and across operations and sales.',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF4F8FE),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2ECFA)),
          ),
          child: Column(
            children: <Widget>[
              _DetailRow(label: 'Flat Number', value: '# 101'),
              const Divider(height: 20),
              _DetailRow(label: 'User Role', value: 'Owner'),
              const Divider(height: 20),
              _DetailRow(label: 'Email', value: 'subba.reddy@aptflow.in'),
              const Divider(height: 20),
              _DetailRow(label: 'Phone', value: '+91 900 123 4567'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFamilyTab() {
    final List<FamilyMemberModel> family = FamilyMemberModel.defaultFamily;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: family.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 1.1,
      ),
      itemBuilder: (BuildContext context, int index) {
        return FamilyMemberTile(member: family[index]);
      },
    );
  }

  Widget _buildEmergencyTab() {
    final List<EmergencyContactModel> contacts = EmergencyContactModel.defaultEmergency;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: contacts.length,
      itemBuilder: (BuildContext context, int index) {
        final EmergencyContactModel contact = contacts[index];
        return EmergencyContactTile(
          contact: contact,
          onCallTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Calling ${contact.name} (${contact.phoneNumber})',
                  style: GoogleFonts.poppins(),
                ),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildOtherTab() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: <Widget>[
          Text(
            'Get a discount for\nSpring Season Up To 30% off!',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'With a 30-day trial for any brand!\nShop with us today!',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Promotional offer redeemed',
                    style: GoogleFonts.poppins(),
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.brandBlueEnd,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Shop Now',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
      ],
    );
  }
}
