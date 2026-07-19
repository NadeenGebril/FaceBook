import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';

class CreateAccountButton extends StatelessWidget {
  const CreateAccountButton({super.key, required this.ontap});
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            child: OutlinedButton(
              onPressed: ontap,
              style: ButtonStyle(
                side: WidgetStateProperty.all(
                  BorderSide(color: AppColors.blueColor),
                ),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Create Account',
                  style: TextStyle(color: AppColors.blueColor, fontSize: 16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
