import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 20),
          child: Text(
            'Facebook',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.blueColor,
            ),
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.only(right: 20, top: 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: Icon(
                  Icons.add_circle_outlined,
                  color: AppColors.blackColor,
                  size: 25,
                ),
              ),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {},
                child: FaIcon(
                  FontAwesomeIcons.magnifyingGlass,
                  color: AppColors.blackColor,
                  size: 20,
                ),
              ),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {},
                child: FaIcon(
                  FontAwesomeIcons.facebookMessenger,
                  color: AppColors.blackColor,
                  size: 22,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
