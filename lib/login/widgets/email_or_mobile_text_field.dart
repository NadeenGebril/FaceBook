import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';

class EmailOrMobileTextField extends StatelessWidget {
  const EmailOrMobileTextField({super.key, required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email or mobile number';
        }

        if (value.contains('@')) {
          final emailRegex = RegExp(r'^[\w]+@gmail\.com$');

          if (!emailRegex.hasMatch(value)) {
            return 'Please enter a valid email address';
          }
        } else {
          final phoneRegex = RegExp(r'^\d{11}$');

          if (!phoneRegex.hasMatch(value)) {
            return 'Please enter a valid mobile number';
          }
        }

        return null;
      },

      decoration: InputDecoration(
        hintText: 'Mobile number or email address',
        hintStyle: TextStyle(color: AppColors.grayColor, fontSize: 16),
        contentPadding: EdgeInsets.all(16),
        fillColor: AppColors.grayBlueColor,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          borderSide: BorderSide(color: AppColors.grayColor),
        ),
      ),
    );
  }
}
