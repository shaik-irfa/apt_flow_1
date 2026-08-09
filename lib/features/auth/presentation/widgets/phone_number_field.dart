import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Reusable phone number entry field with integrated +91. prefix, divider, and single-container styling matching Figma design.
class PhoneNumberField extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;

  const PhoneNumberField({
    super.key,
    required this.controller,
    this.onChanged,
    this.validator,
  });

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasError = _errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Mobile Number',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF475569), // Slate grey label
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: hasError
                  ? const Color(0xFFDC2626) // Error red border
                  : (_isFocused ? const Color(0xFF001E75) : const Color(0xFFCBD5E1)), // Focused blue or slate-300 border
              width: _isFocused || hasError ? 1.5 : 1.0,
            ),
          ),
          child: Row(
            children: <Widget>[
              // +91. country prefix box
              Container(
                width: 65,
                height: 52,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F5F9), // Light grey background
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(7),
                    bottomLeft: Radius.circular(7),
                  ),
                  border: Border(
                    right: BorderSide(
                      color: Color(0xFFCBD5E1), // Divider line
                      width: 1.0,
                    ),
                  ),
                ),
                child: Text(
                  '+91.',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF0F172A),
                  ),
                ),
              ),
              // Mobile Number Input field
              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  onChanged: (String val) {
                    if (widget.onChanged != null) {
                      widget.onChanged!(val);
                    }
                    if (_errorText != null) {
                      setState(() {
                        _errorText = widget.validator != null
                            ? widget.validator!(val)
                            : _defaultValidator(val);
                      });
                    }
                  },
                  validator: (String? val) {
                    final String? err = widget.validator != null
                        ? widget.validator!(val)
                        : _defaultValidator(val);
                    setState(() {
                      _errorText = err;
                    });
                    return err;
                  },
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF0F172A),
                    letterSpacing: 1.5,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Enter mobile number',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF94A3B8),
                      letterSpacing: 0,
                    ),
                    counterText: '',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    errorStyle: const TextStyle(height: 0, fontSize: 0),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              _errorText!,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: const Color(0xFFDC2626),
              ),
            ),
          ),
        ],
      ],
    );
  }

  static String? _defaultValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    }
    if (value.trim().length != 10) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }
}
