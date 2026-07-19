import 'package:facebook/core/assets.dart';
import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SharingIdeasWidget extends StatelessWidget {
  const SharingIdeasWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 20, right: 20, bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(AssetsData.profileImage),
          ),
          SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'What\'s on Your Mind?',
                hintStyle: TextStyle(color: AppColors.grayColor),
                border: InputBorder.none,
              ),
            ),
          ),
          Transform.flip(
            flipX: true,
            child: FaIcon(
              FontAwesomeIcons.images,
              color: Color(0xFF0de571),
              size: 25,
            ),
          ),
        ],
      ),
    );
  }
}
