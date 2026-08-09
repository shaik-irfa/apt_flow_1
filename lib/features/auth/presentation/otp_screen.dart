import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import 'widgets/auth_header.dart';
import 'widgets/otp_field.dart';
import 'widgets/primary_button.dart';

/// OTP verification screen matching Figma design with local 6-digit validation.
class OtpScreen extends StatefulWidget {
  final String? phoneNumber;

  const OtpScreen({
    super.key,
    this.phoneNumber,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _enteredOtp = '';
  String? _errorMessage;

  void _onVerifyPressed() {
    if (_enteredOtp.length == 6) {
      setState(() {
        _errorMessage = null;
      });
      FocusScope.of(context).unfocus();
      context.go('/dashboard');
    } else {
      setState(() {
        _errorMessage = 'Please enter complete 6-digit verification code';
      });
    }
  }

  void _onResendPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Verification code resent successfully',
          style: GoogleFonts.poppins(),
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final String displayPhone = widget.phoneNumber ?? '+91 XXXXX XXXXX';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            // Curved Blue Brand Header
            const AuthHeader(),

            // OTP Input Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 8),
                  Text(
                    'Verify with OTP',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Sent to $displayPhone',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // 6-Digit OTP Field
                  OTPField(
                    onChanged: (String otp) {
                      setState(() {
                        _enteredOtp = otp;
                        if (_errorMessage != null) {
                          _errorMessage = null;
                        }
                      });
                    },
                    onCompleted: (String otp) {
                      setState(() {
                        _enteredOtp = otp;
                        _errorMessage = null;
                      });
                      _onVerifyPressed();
                    },
                  ),

                  if (_errorMessage != null) ...<Widget>[
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.error,
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Resend OTP section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        "Haven't received? ",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      GestureDetector(
                        onTap: _onResendPressed,
                        child: Text(
                          'Resend OTP',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Primary Verify Button
                  PrimaryButton(
                    title: 'Verify',
                    isEnabled: _enteredOtp.length == 6,
                    onPressed: _onVerifyPressed,
                  ),
                  SizedBox(height: size.height * 0.05),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
