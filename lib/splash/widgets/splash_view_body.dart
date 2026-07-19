import 'package:facebook/core/assets.dart';
import 'package:facebook/core/colors.dart';
import 'package:facebook/login/login_view.dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: Center(
                  child: Icon(
                    Icons.facebook,
                    size: 120,
                    color: AppColors.blueColor,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'from Meta',
                  style: TextStyle(color: AppColors.grayColor, fontSize: 16),
                ),
                Image(
                  image: AssetImage(AssetsData.splashMetaImage),
                  width: 100,
                  height: 50,
                  color: AppColors.blueColor,
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
