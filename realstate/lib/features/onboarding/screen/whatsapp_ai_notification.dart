import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realstate/routes/routes_name.dart';
import 'package:realstate/widgets/custom_button.dart';
import 'package:realstate/widgets/custom_text_field.dart';

import '../../../core/consts/image_consts.dart';
import '../../../core/styles/text_styles.dart';

class WhatsappAiNotification extends StatelessWidget {
  const WhatsappAiNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(top: 50, left: 20),
            height: 400.h,
            width: double.infinity.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(ImageConst.onboardingBg),
              ),
            ),
            child: Align(
              alignment: AlignmentGeometry.topLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(height: 50, width: 150, ImageConst.logo),
                  Container(
                    margin: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.withOpacity(0.15),
                            shadowColor: Colors.transparent,
                            elevation: 0,
                            side: const BorderSide(color: Colors.white54),
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                          ),
                          onPressed: () => Get.offAllNamed(RoutesName.home),
                          child: Text(
                            "Skip",
                            style: AppTextStyles.buttonTextStyle().copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.all(20.dm),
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
                        children: [
                          Text(
                            "Whatsapp AI Notification",
                            style: AppTextStyles.titleStyle(),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "The more we know, the better we match.",
                            style: AppTextStyles.subtitleStyle(),
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Enter your whatsapp number",
                            style: AppTextStyles.buttonTextStyle(),
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            title: "Number",
                            prefixIcon: CupertinoIcons.phone,
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: true,
                                onChanged: (value) {},
                                activeColor: Colors.yellow,
                              ),
                              Align(
                                alignment: AlignmentGeometry.center,
                                child: Expanded(
                                  child: Text(
                                    "Leo ullamcorper placerat habitasse orci laoreet facilisis eget id. Ullamcorper augue.",
                                    style: AppTextStyles.w4s14(),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          CustomButton(
                            title: "Get Started",
                            onPress: () {
                              Get.offAllNamed(RoutesName.mainScreen);
                            },
                          ),
                          SizedBox(height: 20.h),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Whatsapp AI Notification",
                          style: AppTextStyles.titleStyle(),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "The more we know, the better we match.",
                          style: AppTextStyles.subtitleStyle(),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          "Enter your whatsapp number",
                          style: AppTextStyles.buttonTextStyle(),
                        ),
                        SizedBox(height: 8.h),
                        CountryCodeTextField(),
                        SizedBox(height: 10.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Checkbox(
                              value: true,
                              onChanged: (value) {},
                              activeColor: Colors.yellow,
                            ),
                            Expanded(
                              child: Text(
                                "Leo ullamcorper placerat habitasse orci laoreet facilisis eget id. Ullamcorper augue.",
                                style: AppTextStyles.w4s14(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        CustomButton(
                          title: "Get Started",
                          onPress: () {
                            Get.offAllNamed(RoutesName.mainScreen);
                          },
                        ),
                        SizedBox(height: 20.h),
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

class CountryCodeTextField extends StatefulWidget {
  const CountryCodeTextField({super.key});

  @override
  State<CountryCodeTextField> createState() => _CountryCodeTextFieldState();
}

class _CountryCodeTextFieldState extends State<CountryCodeTextField> {
  String selectedCode = '+880';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedCode,
              icon: const Icon(Icons.arrow_drop_down),
              items: const [
                DropdownMenuItem(value: '+880', child: Text('🇧🇩 +880')),
                DropdownMenuItem(value: '+91', child: Text('🇮🇳 +91')),
                DropdownMenuItem(value: '+1', child: Text('🇺🇸 +1')),
                DropdownMenuItem(value: '+44', child: Text('🇬🇧 +44')),
                DropdownMenuItem(value: '+966', child: Text('🇸🇦 +966')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedCode = value!;
                });
              },
            ),
          ),
          Container(
            width: 1,
            height: 24.h,
            color: Colors.grey.shade400,
            margin: EdgeInsets.symmetric(horizontal: 8.w),
          ),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Enter phone number',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
