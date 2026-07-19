import 'package:contained_tab_bar_view/contained_tab_bar_view.dart';
import 'package:facebook/core/assets.dart';
import 'package:facebook/core/colors.dart';
import 'package:facebook/home/widgets/custom_app_bar.dart';
import 'package:facebook/home/widgets/home_view_body.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TapbarViewBody extends StatelessWidget {
  const TapbarViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          CustomAppBar(),
          Expanded(
            child: Container(
              color: Colors.transparent,
              child: ContainedTabBarView(
                tabBarProperties: TabBarProperties(
                  labelColor: AppColors.blueColor,
                  unselectedLabelColor: AppColors.grayColor,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.blueColor,
                        width: 3.0,
                      ),
                    ),
                  ),
                ),
                tabs: [
                  FaIcon(FontAwesomeIcons.solidHouse, size: 25),
                  FaIcon(FontAwesomeIcons.display, size: 25),
                  Icon(Icons.storefront_outlined, size: 30),
                  FaIcon(FontAwesomeIcons.circleUser, size: 25),
                  FaIcon(FontAwesomeIcons.bell, size: 25),
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: NetworkImage(AssetsData.profileImage),
                  ),
                ],
                views: [
                  HomeViewBody(),
                  Center(child: Text('2')),
                  Center(child: Text('3')),
                  Center(child: Text('4')),
                  Center(child: Text('5')),
                  Center(child: Text('6')),
                ],
                onChange: (index) => print(index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
