import 'package:facebook/core/colors.dart';
import 'package:facebook/home/widgets/posts_list_widget.dart';
import 'package:facebook/home/widgets/sharing_ideas_widget.dart';
import 'package:facebook/home/widgets/stories_list_widget.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SharingIdeasWidget()),
          SliverToBoxAdapter(
            child: Divider(color: AppColors.blackColor, thickness: 0.5),
          ),
          SliverToBoxAdapter(child: StoriesListWidget()),
          SliverToBoxAdapter(
            child: Divider(color: AppColors.blackColor, thickness: 0.5),
          ),
          PostsListWidget(),
        ],
      ),
    );
  }
}
