import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../../../../shared/widgets/reusable_form_field.dart';
import '../../auth/presentation/widgets/primary_button.dart';

/// Form screen for adding new Minutes of Meeting matching Figma layout.
class AddMomScreen extends StatefulWidget {
  const AddMomScreen({super.key});

  @override
  State<AddMomScreen> createState() => _AddMomScreenState();
}

class _AddMomScreenState extends State<AddMomScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _pointsController;
  late final TextEditingController _attendeesController;
  String? _selectedDateTime = '05 Aug 2026 | 06:30 PM - 07:35 PM';

  static const List<String> _dateOptions = <String>[
    '05 Aug 2026 | 06:30 PM - 07:35 PM',
    '08 Aug 2026 | 07:00 PM - 07:30 PM',
    '12 Aug 2026 | 05:30 PM - 05:35 PM',
    '18 Aug 2026 | 06:00 PM - 06:05 PM',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _pointsController = TextEditingController();
    _attendeesController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _pointsController.dispose();
    _attendeesController.dispose();
    super.dispose();
  }

  void _onSavePressed() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Meeting minutes saved successfully',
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
          'Minutes of Meeting',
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
                  label: 'Meeting Agenda Title',
                  hintText: 'Enter title',
                  controller: _titleController,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Agenda title is required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Date & Time',
                  isDropdown: true,
                  dropdownItems: _dateOptions,
                  selectedDropdownValue: _selectedDateTime,
                  onDropdownChanged: (String? val) {
                    setState(() {
                      _selectedDateTime = val;
                    });
                  },
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Discussion Points',
                  hintText: 'Enter discussion points...',
                  controller: _pointsController,
                  maxLines: 4,
                  validator: (String? val) =>
                      val == null || val.trim().isEmpty ? 'Discussion points required' : null,
                ),
                const SizedBox(height: 20),
                ReusableFormField(
                  label: 'Attendees',
                  hintText: 'Enter attendees list',
                  controller: _attendeesController,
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
