import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/routes/routes_name.dart';
import 'package:realstate/widgets/custom_button.dart';
import 'package:realstate/widgets/logo.dart';

import '../../../core/styles/text_styles.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          logo(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 380.h,
              padding: EdgeInsets.all(20),
              width: double.infinity,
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
                          Text(
                            "Find your dream space with ease",
                            style: AppTextStyles.titleStyle(),
                          ),
                          Text(
                            "Discover homes with ease. Tailored just for you",
                            style: AppTextStyles.subtitleStyle(),
                          ),
                          SizedBox(height: 10.h),
                          CustomButton(
                            title: "Get Started",
                            onPress: () {
                              Get.offNamed(RoutesName.login);
                            },
                          ),
                          SizedBox(height: 10.h),

                          Text(
                            "Take your first step toward a healthier, more active lifestyle & help you reach your running goals.",
                            style: AppTextStyles.w4s14(),
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text(
                          "Find your dream space with ease",
                          style: AppTextStyles.titleStyle(),
                        ),
                        Text(
                          "Discover homes with ease. Tailored just for you",
                          style: AppTextStyles.subtitleStyle(),
                        ),
                        SizedBox(height: 10.h),
                        CustomButton(
                          title: "Get Started",
                          onPress: () {
                            Get.offNamed(RoutesName.login);
                          },
                        ),
                        SizedBox(height: 10.h),

                        Text(
                          "Take your first step toward a healthier, more active lifestyle & help you reach your running goals.",
                          style: AppTextStyles.w4s14(),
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
