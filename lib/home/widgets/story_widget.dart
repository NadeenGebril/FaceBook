import 'package:facebook/core/colors.dart';
import 'package:facebook/core/dimentions.dart';
import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  const StoryWidget({
    super.key,
    required this.storyImageUrl,
    required this.profileImageUrl,
  });
  final String storyImageUrl;
  final String profileImageUrl;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.all(Radius.circular(20)),
            image: DecorationImage(
              image: NetworkImage(storyImageUrl),
              fit: BoxFit.cover,
            ),
          ),
          width: Dimensions.screenWidth(context) / 3.2,
          margin: EdgeInsets.all(8),
        ),
        Positioned(
          top: 15,
          left: 15,
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.blueColor,
            child: CircleAvatar(
              radius: 19,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ),
        ),
      ],
    );
  }
}
