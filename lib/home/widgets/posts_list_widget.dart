import 'package:facebook/home/model/post_model.dart';
import 'package:facebook/home/widgets/post_widget.dart';
import 'package:flutter/material.dart';

class PostsListWidget extends StatelessWidget {
  const PostsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<PostModel> posts = [
      PostModel(
        postImage:
            'https://c4.wallpaperflare.com/wallpaper/444/570/493/lionel-messi-football-barcelona-grandola-wallpaper-preview.jpg',
        profileImage:
            'https://c4.wallpaperflare.com/wallpaper/444/570/493/lionel-messi-football-barcelona-grandola-wallpaper-preview.jpg',
        name: 'Route',
        time: '8h',
      ),
      PostModel(
        postImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZ6bYuO2bRkHD6UuH_aEr2KhvxjyGgNReGAQ&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZ6bYuO2bRkHD6UuH_aEr2KhvxjyGgNReGAQ&s',
        name: 'Route',
        time: '8h',
      ),
      PostModel(
        postImage:
            'https://assets.kooora.com/images/v3/kooora_1248788_1/20221218-afp_334t6dv_afp.jpg?quality=60&auto=webp&format=pjpg',
        profileImage:
            'https://assets.kooora.com/images/v3/kooora_1248788_1/20221218-afp_334t6dv_afp.jpg?quality=60&auto=webp&format=pjpg',
        name: 'Route',
        time: '8h',
      ),
      PostModel(
        postImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCefSN-GpgUwVq_tty3T_NJ_0Mn23YTsfYPg&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCefSN-GpgUwVq_tty3T_NJ_0Mn23YTsfYPg&s',
        name: 'Route',
        time: '8h',
      ),
      PostModel(
        postImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzv1YK9G2lT4x3kcFiT942ZbW-jh_DlMSDmA&s',
        profileImage:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzv1YK9G2lT4x3kcFiT942ZbW-jh_DlMSDmA&s',
        name: 'Route',
        time: '8h',
      ),
      PostModel(
        postImage:
            'https://i.pinimg.com/736x/fe/a4/f5/fea4f52f2586120e927aa97b8823a4e6.jpg',
        profileImage:
            'https://i.pinimg.com/736x/fe/a4/f5/fea4f52f2586120e927aa97b8823a4e6.jpg',
        name: 'Route',
        time: '8h',
      ),
    ];
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return PostWidget(
          name: posts[index].name!,
          postImage: posts[index].postImage!,
          time: posts[index].time!,
          profileImage: posts[index].profileImage!,
        );
      }, childCount: posts.length),
    );
  }
}
