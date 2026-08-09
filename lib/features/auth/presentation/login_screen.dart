import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import 'widgets/auth_header.dart';
import 'widgets/divider_with_text.dart';
import 'widgets/phone_number_field.dart';
import 'widgets/primary_button.dart';
import 'widgets/social_button.dart';

/// Login / Sign In screen matching Figma design with local phone number validation.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onSignInPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      context.go(
        '/otp',
        extra: '+91 ${_phoneController.text.trim()}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Curved Blue Brand Header
            const AuthHeader(),

            // Form Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SizedBox(height: 8),
                    Text(
                      'Sign In or Sign Up',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Enter your 10-digit mobile number to get started.',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Mobile Number Field
                    PhoneNumberField(
                      controller: _phoneController,
                      onChanged: (String value) {
                        if (value.length == 10) {
                          _formKey.currentState?.validate();
                        }
                      },
                    ),
                    const SizedBox(height: 28),

                    // Primary Sign In Action Button
                    PrimaryButton(
                      title: 'Sign In',
                      onPressed: _onSignInPressed,
                    ),
                    const SizedBox(height: 28),

                    // Divider with "or"
                    const DividerWithText(text: 'or'),
                    const SizedBox(height: 24),

                    // Social Sign In Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SocialButton(
                          type: SocialType.google,
                          onPressed: () {
                            // UI placeholder action
                          },
                        ),
                        const SizedBox(width: 20),
                        SocialButton(
                          type: SocialType.apple,
                          onPressed: () {
                            // UI placeholder action
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: size.height * 0.05),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
