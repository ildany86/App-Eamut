import 'package:flutter/material.dart';
import 'package:eamut/constants/constants.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;

  const CustomInputField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppLayout.radius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: BrandColors.blue, width: 2),
          borderRadius: BorderRadius.circular(AppLayout.radius),
        ),
        labelStyle: const TextStyle(color: BrandColors.blue),
      ),
    );
  }
}
