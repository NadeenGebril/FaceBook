import 'package:facebook/core/assets.dart';
import 'package:facebook/core/colors.dart';
import 'package:facebook/core/dimentions.dart';
import 'package:flutter/material.dart';

class CreateStoryWidget extends StatelessWidget {
  const CreateStoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            color: Colors.white,
            image: DecorationImage(
              image: NetworkImage(AssetsData.profileImage),
              fit: BoxFit.cover,
            ),
          ),
          width: Dimensions.screenWidth(context) / 3.2,
          margin: EdgeInsets.all(8),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Container(
            height: Dimensions.screenHeight(context) / 14,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            width: Dimensions.screenWidth(context) / 3.2,
            margin: EdgeInsets.all(8),
            padding: EdgeInsets.only(left: 10, right: 10, top: 15, bottom: 10),
            child: Center(
              child: Text(
                'Create a\n Story',
                style: TextStyle(
                  color: AppColors.blackColor,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: Dimensions.screenHeight(context) / 15.5,
          right: 0,
          left: 0,
          child: CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.whiteColor,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: AppColors.blueColor,
              child: Icon(Icons.add, color: AppColors.whiteColor, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
