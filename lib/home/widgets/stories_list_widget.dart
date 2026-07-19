import 'package:facebook/core/dimentions.dart';
import 'package:facebook/home/model/story_model.dart';
import 'package:facebook/home/widgets/create_story_widget.dart';
import 'package:facebook/home/widgets/story_widget.dart';
import 'package:flutter/material.dart';

class StoriesListWidget extends StatelessWidget {
  const StoriesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<StoryModel> stories = [
      StoryModel(
        storyImage:
            'https://c4.wallpaperflare.com/wallpaper/444/570/493/lionel-messi-football-barcelona-grandola-wallpaper-preview.jpg',
        profileImage:
            'https://c4.wallpaperflare.com/wallpaper/444/570/493/lionel-messi-football-barcelona-grandola-wallpaper-preview.jpg',
      ),
      StoryModel(
        storyImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZ6bYuO2bRkHD6UuH_aEr2KhvxjyGgNReGAQ&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZ6bYuO2bRkHD6UuH_aEr2KhvxjyGgNReGAQ&s',
      ),
      StoryModel(
        storyImage:
            'https://assets.kooora.com/images/v3/kooora_1248788_1/20221218-afp_334t6dv_afp.jpg?quality=60&auto=webp&format=pjpg',
        profileImage:
            'https://assets.kooora.com/images/v3/kooora_1248788_1/20221218-afp_334t6dv_afp.jpg?quality=60&auto=webp&format=pjpg',
      ),
      StoryModel(
        storyImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCefSN-GpgUwVq_tty3T_NJ_0Mn23YTsfYPg&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCefSN-GpgUwVq_tty3T_NJ_0Mn23YTsfYPg&s',
      ),
      StoryModel(
        storyImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzv1YK9G2lT4x3kcFiT942ZbW-jh_DlMSDmA&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzv1YK9G2lT4x3kcFiT942ZbW-jh_DlMSDmA&s',
      ),
      StoryModel(
        storyImage:
            'https://i.pinimg.com/736x/fe/a4/f5/fea4f52f2586120e927aa97b8823a4e6.jpg',
        profileImage:
            'https://i.pinimg.com/736x/fe/a4/f5/fea4f52f2586120e927aa97b8823a4e6.jpg',
      ),
    ];
    return SizedBox(
      height: Dimensions.screenHeight(context) / 4.2,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return CreateStoryWidget();
          } else {
            return StoryWidget(
              profileImageUrl: stories[index - 1].profileImage!,
              storyImageUrl: stories[index - 1].storyImage!,
            );
          }
        },
      ),
    );
  }
}
