import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../../../../shared/widgets/reusable_form_field.dart';

/// Screen for adding a new notice matching the Figma design.
class AddNoticeScreen extends StatefulWidget {
  const AddNoticeScreen({super.key});

  @override
  State<AddNoticeScreen> createState() => _AddNoticeScreenState();
}

class _AddNoticeScreenState extends State<AddNoticeScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  final TextEditingController _headingController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  String? _selectedCategory;
  
  final List<String> _categories = <String>[
    'General',
    'Maintenance',
    'Event',
    'Emergency',
  ];

  @override
  void dispose() {
    _headingController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _saveNotice() {
    if (_formKey.currentState?.validate() ?? false) {
      // Simulate saving notice
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Notice saved successfully!',
            style: GoogleFonts.poppins(),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
      context.pop();
    }
  }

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
          'Add a New Notice',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ReusableFormField(
                label: 'Notice Heading',
                controller: _headingController,
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a heading';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ReusableFormField(
                label: 'Category',
                isDropdown: true,
                dropdownItems: _categories,
                selectedDropdownValue: _selectedCategory,
                onDropdownChanged: (String? newValue) {
                  setState(() {
                    _selectedCategory = newValue;
                  });
                },
              ),
              const SizedBox(height: 20),
              ReusableFormField(
                label: 'Notice Message',
                controller: _messageController,
                maxLines: 6,
                validator: (String? value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a message';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveNotice,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brandBlueEnd,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  'Save',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
