import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../../../../shared/widgets/reusable_form_field.dart';
import '../../auth/presentation/widgets/primary_button.dart';
import '../models/vendor_model.dart';

/// Reusable screen for adding a new vendor or editing an existing vendor matching Figma.
class AddEditVendorScreen extends StatefulWidget {
  final VendorModel? vendorToEdit;

  const AddEditVendorScreen({
    super.key,
    this.vendorToEdit,
  });

  @override
  State<AddEditVendorScreen> createState() => _AddEditVendorScreenState();
}

class _AddEditVendorScreenState extends State<AddEditVendorScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _mobileController;
  late final TextEditingController _whatsappController;
  String? _selectedCategory;

  static const List<String> _categories = <String>[
    'Carpenter',
    'Electrician',
    'Plumber',
    'House Maid',
    'Painting Contractor',
    'Civil Work Contractor',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.vendorToEdit?.name ?? '');
    _mobileController =
        TextEditingController(text: widget.vendorToEdit?.mobileNumber ?? '+91, 900 123 4567');
    _whatsappController =
        TextEditingController(text: widget.vendorToEdit?.whatsappNumber ?? '+91, 900 123 4567');
    _selectedCategory = widget.vendorToEdit?.category ?? 'Carpenter';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  bool get _isEditing => widget.vendorToEdit != null;

  void _onSavePressed() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? 'Vendor updated successfully' : 'Vendor added successfully',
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
    final String title = _isEditing ? 'Edit a Vendor' : 'Add a New Vendor';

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
          title,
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
                  label: 'Vendor Full Name',
                  hintText: 'Enter full name',
                  controller: _nameController,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Name is required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Mobile Number',
                  hintText: '+91, 900 123 4567',
                  controller: _mobileController,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Mobile number is required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Whatsapp Number',
                  hintText: '+91, 900 123 4567',
                  controller: _whatsappController,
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
