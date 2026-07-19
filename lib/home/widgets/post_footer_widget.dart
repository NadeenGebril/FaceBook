import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PostFooterWidget extends StatelessWidget {
  const PostFooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: FaIcon(
              FontAwesomeIcons.heart,
              color: AppColors.blackColor,
              size: 22,
            ),
            // FaIcon(
            //   FontAwesomeIcons.solidHeart,
            //   color: Colors.red,size: 22,
            // ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: FaIcon(
              FontAwesomeIcons.message,
              color: AppColors.blackColor,
              size: 22,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: FaIcon(
              FontAwesomeIcons.paperPlane,
              color: AppColors.blackColor,
              size: 22,
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.all(10),
            child: FaIcon(
              FontAwesomeIcons.bookmark,
              color: AppColors.blackColor,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
