import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({super.key, required this.controller});
  final TextEditingController controller;
  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: (value) {
        print('Password Validator');
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }

        if (value.length < 8) {
          return 'Password must be at least 8 characters';
        }

        if (!RegExp(r'[A-Z]').hasMatch(value)) {
          return 'Password must contain an uppercase letter';
        }

        if (!RegExp(r'[a-z]').hasMatch(value)) {
          return 'Password must contain a lowercase letter';
        }

        if (!RegExp(r'[0-9]').hasMatch(value)) {
          return 'Password must contain a number';
        }

        if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
          return 'Password must contain a special character';
        }

        return null;
      },

      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: 'password',
        contentPadding: EdgeInsets.all(16),
        hintStyle: TextStyle(color: AppColors.grayColor, fontSize: 16),
        fillColor: AppColors.grayBlueColor,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          borderSide: BorderSide(color: AppColors.grayColor),
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility_off : Icons.visibility,
            color: AppColors.grayColor,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
    );
  }
}
