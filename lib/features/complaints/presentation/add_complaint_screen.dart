import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../../../../shared/widgets/reusable_form_field.dart';
import '../../auth/presentation/widgets/primary_button.dart';

/// Form screen for adding a new complaint matching Figma layout.
class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({super.key});

  @override
  State<AddComplaintScreen> createState() => _AddComplaintScreenState();
}

class _AddComplaintScreenState extends State<AddComplaintScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _photosController;
  String? _selectedCategory = 'Plumbing';

  static const List<String> _categories = <String>[
    'Plumbing',
    'Electrical',
    'Housekeeping',
    'Security',
    'Amenities',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descController = TextEditingController();
    _photosController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _photosController.dispose();
    super.dispose();
  }

  void _onSavePressed() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Complaint submitted successfully',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: AppColors.primary,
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
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ReusableFormField(
                  label: 'Notice Heading',
                  hintText: 'Enter title',
                  controller: _titleController,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Heading is required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Category',
                  isDropdown: true,
                  dropdownItems: _categories,
                  selectedDropdownValue: _selectedCategory,
                  onDropdownChanged: (String? val) {
                    setState(() {
                      _selectedCategory = val;
                    });
                  },
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Notice Message',
                  hintText: 'Enter complaint details...',
                  controller: _descController,
                  maxLines: 5,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Message details required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Upload Photos',
                  hintText: 'Select file or photos',
                  controller: _photosController,
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  title: 'Save',
                  onPressed: _onSavePressed,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
