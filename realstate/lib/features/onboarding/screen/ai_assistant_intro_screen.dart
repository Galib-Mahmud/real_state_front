import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realstate/widgets/logo.dart';

import '../../../core/consts/image_consts.dart';
import '../../../core/styles/text_styles.dart';
import '../../../routes/routes_name.dart';
import '../../../widgets/custom_button.dart';

class AiAssistantIntroScreen extends StatelessWidget {
  const AiAssistantIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          logo(),

          /// 🔹 Bottom Content Area
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 590.h,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth > 600) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          /// 🔹 AI Icon
                          Align(
                            alignment: AlignmentDirectional.topStart,
                            child: Image.asset(
                              ImageConst.aiIntro,
                              height: 64.h,
                              width: 64.w,
                            ),
                          ),
                          SizedBox(height: 10.h),

                          /// 🔹 Title
                          Text(
                            "Introducing AI Assistant",
                            style: AppTextStyles.titleStyle(),
                          ),
                          SizedBox(height: 8.h),

                          /// 🔹 Description
                          Text(
                            "Let our AI do the hunting—just tell it what you need. Find homes faster with personalized suggestions, smart filters, and instant answers.",
                            style: AppTextStyles.subtitleStyle(),
                          ),
                          SizedBox(height: 16.h),

                          /// 🔹 Info Cards Section
                          Container(
                            width:500,
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F2F4),
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Column(
                              children: const [
                                AiIntroCard(
                                  title: "Instant Recommendations",
                                  subTitle:
                                      "No more endless scrolling—just describe what you want, we’ll suggest instantly.",
                                ),
                                SizedBox(height: 12),
                                AiIntroCard(
                                  title: "Smart Filters",
                                  subTitle:
                                      "Tell the assistant your priorities, and it’ll show results that match perfectly.",
                                ),
                                SizedBox(height: 12),
                                AiIntroCard(
                                  title: "Instant Answers",
                                  subTitle:
                                      "Ask questions like 'Is it pet-friendly?' and get answers instantly.",
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20.h),

                          /// 🔹 Next Button
                          CustomButton(
                            title: "Next",
                            onPress: () {
                              Get.offNamed(RoutesName.whatsappNotification);
                            },
                          ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 🔹 AI Icon
                        Align(
                          alignment: AlignmentDirectional.topStart,
                          child: Image.asset(
                            ImageConst.aiIntro,
                            height: 64.h,
                            width: 64.w,
                          ),
                        ),
                        SizedBox(height: 10.h),

                        /// 🔹 Title
                        Text(
                          "Introducing AI Assistant",
                          style: AppTextStyles.titleStyle(),
                        ),
                        SizedBox(height: 8.h),

                        /// 🔹 Description
                        Text(
                          "Let our AI do the hunting—just tell it what you need. Find homes faster with personalized suggestions, smart filters, and instant answers.",
                          style: AppTextStyles.subtitleStyle(),
                        ),
                        SizedBox(height: 16.h),

                        /// 🔹 Info Cards Section
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F2F4),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Column(
                            children: const [
                              AiIntroCard(
                                title: "Instant Recommendations",
                                subTitle:
                                    "No more endless scrolling—just describe what you want, we’ll suggest instantly.",
                              ),
                              SizedBox(height: 12),
                              AiIntroCard(
                                title: "Smart Filters",
                                subTitle:
                                    "Tell the assistant your priorities, and it’ll show results that match perfectly.",
                              ),
                              SizedBox(height: 12),
                              AiIntroCard(
                                title: "Instant Answers",
                                subTitle:
                                    "Ask questions like 'Is it pet-friendly?' and get answers instantly.",
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// 🔹 Next Button
                        CustomButton(
                          title: "Next",
                          onPress: () {
                            Get.offNamed(RoutesName.whatsappNotification);
                          },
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

/// 🔹 Reusable Info Card
class AiIntroCard extends StatelessWidget {
  final String title;
  final String subTitle;

  const AiIntroCard({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.verified, color: Colors.black, size: 28),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.buttonTextStyle()),
              SizedBox(height: 4.h),
              Text(
                subTitle,
                style: AppTextStyles.w4s14(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
