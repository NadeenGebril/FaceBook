import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key, required this.ontap});
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            child: ElevatedButton(
              onPressed: ontap,
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(AppColors.blueColor),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Login',
                  style: TextStyle(fontSize: 20, color: AppColors.whiteColor),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
