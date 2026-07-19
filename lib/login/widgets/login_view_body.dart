import 'package:facebook/core/assets.dart';
import 'package:facebook/core/colors.dart';
import 'package:facebook/core/dimentions.dart';
import 'package:facebook/home/home_view.dart';
import 'package:facebook/login/widgets/create_account_button.dart';
import 'package:facebook/login/widgets/email_or_mobile_text_field.dart';
import 'package:facebook/login/widgets/login_button.dart';
import 'package:facebook/login/widgets/password_text_field.dart';
import 'package:flutter/material.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final formKey = GlobalKey<FormState>();

  final emailOrMobileController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailOrMobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 40),
                  Icon(Icons.facebook, size: 100, color: AppColors.blueColor),
                  SizedBox(height: 40),
                  EmailOrMobileTextField(controller: emailOrMobileController),
                  SizedBox(height: 20),
                  PasswordTextField(controller: passwordController),
                  SizedBox(height: 40),
                  LoginButton(
                    ontap: () {
                      print('Login Button Pressed');
                      if (formKey.currentState!.validate()) {
                        print('Valid');

                        print(emailOrMobileController.text);
                        print(passwordController.text);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return HomeView();
                            },
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgotten password?',
                      style: TextStyle(
                        color: AppColors.grayColor,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  SizedBox(height: Dimensions.screenHeight(context) / 5),
                  CreateAccountButton(ontap: () {}),
                  SizedBox(height: 8),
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
          ),
        ),
      ),
    );
  }
}
