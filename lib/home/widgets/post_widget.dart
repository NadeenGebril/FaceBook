import 'package:facebook/core/colors.dart';
import 'package:facebook/core/dimentions.dart';
import 'package:facebook/home/widgets/post_footer_widget.dart';
import 'package:facebook/home/widgets/post_header_widget.dart';
import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({
    super.key,
    required this.name,
    required this.time,
    required this.postImage,
    required this.profileImage,
  });
  final String name;
  final String time;
  final String postImage;
  final String profileImage;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: Dimensions.screenHeight(context) / 2.5,
          width: Dimensions.screenWidth(context),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: PostHeaderWidget(
                  profileImage: profileImage,
                  name: name,
                  time: time,
                ),
              ),
              Expanded(
                child: Image(
                  width: Dimensions.screenWidth(context),
                  image: NetworkImage(postImage),
                  fit: BoxFit.contain,
                ),
              ),
              PostFooterWidget(),
            ],
          ),
        ),
        Divider(color: AppColors.blackColor, thickness: 1),
      ],
    );
  }
}
