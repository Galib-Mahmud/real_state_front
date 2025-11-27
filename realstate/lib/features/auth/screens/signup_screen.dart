import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realstate/widgets/custom_text_field.dart';
import 'package:realstate/widgets/logo.dart';
import 'package:realstate/widgets/social_button.dart';

import '../../../core/consts/image_consts.dart';
import '../../../core/styles/text_styles.dart';
import '../../../routes/routes_name.dart';
import '../../../widgets/custom_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          logo(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.all(20.dm),
              height: 400.h,
              width: double.infinity.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: SingleChildScrollView(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 600) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Text("Sign Up", style: AppTextStyles.titleStyle()),
                          Text(
                            "We’ll help you find the right space—fast.",
                            style: AppTextStyles.subtitleStyle(),
                          ),
                          SizedBox(height: 10.h),
                          CustomTextField(
                            title: 'Email',
                            prefixIcon: Icons.email_outlined,
                          ),
                          CustomTextField(
                            isPasswordField: true,
                            title: 'Create Password',
                            prefixIcon: Icons.lock_outline,
                          ),
                          CustomButton(
                            title: "Continue",
                            onPress: () {
                              Get.offNamed(RoutesName.aiAssistantIntro);
                            },
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don’t have an account?",
                                style: AppTextStyles.w4s14(),
                              ),
                              TextButton(
                                onPressed: () {
                                  Get.toNamed(RoutesName.login);
                                },
                                child: Text(
                                  "sign in here",
                                  style: AppTextStyles.w4s14().copyWith(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Row(
                            spacing: 20.dm,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SocialButton(
                                onPress: () {},
                                icon: ImageConst.googleIcon,
                              ),
                              SocialButton(
                                onPress: () {},
                                icon: ImageConst.facebookIcon,
                              ),
                            ],
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text("Sign Up", style: AppTextStyles.titleStyle()),
                        Text(
                          "We’ll help you find the right space—fast.",
                          style: AppTextStyles.subtitleStyle(),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          title: 'Email',
                          prefixIcon: Icons.email_outlined,
                        ),
                        CustomTextField(
                          isPasswordField: true,
                          title: 'Create Password',
                          prefixIcon: Icons.lock_outline,
                        ),
                        CustomButton(
                          title: "Continue",
                          onPress: () {
                            Get.offNamed(RoutesName.aiAssistantIntro);
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have an account?",
                              style: AppTextStyles.w4s14(),
                            ),
                            TextButton(
                              onPressed: () {
                                Get.toNamed(RoutesName.login);
                              },
                              child: Text(
                                "sign in here",
                                style: AppTextStyles.w4s14().copyWith(
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Row(
                          spacing: 20.dm,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SocialButton(
                              onPress: () {},
                              icon: ImageConst.googleIcon,
                            ),
                            SocialButton(
                              onPress: () {},
                              icon: ImageConst.facebookIcon,
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
