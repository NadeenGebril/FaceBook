import 'package:facebook/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PostHeaderWidget extends StatelessWidget {
  const PostHeaderWidget({
    super.key,
    required this.name,
    required this.time,
    required this.profileImage,
  });
  final String profileImage;
  final String name;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(radius: 25, backgroundImage: NetworkImage(profileImage)),
        SizedBox(width: 10),
        Column(
          children: [
            Text(
              name,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                Text(
                  time + ' .',
                  style: TextStyle(fontSize: 15, color: AppColors.grayColor),
                ),
                Icon(Icons.public, size: 15, color: AppColors.grayColor),
              ],
            ),
          ],
        ),
        Spacer(),
        FaIcon(FontAwesomeIcons.ellipsis),
      ],
    );
  }
}
