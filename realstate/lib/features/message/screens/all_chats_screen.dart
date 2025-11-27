import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:realstate/routes/routes_name.dart';

class AllChatsScreen extends StatelessWidget {
  const AllChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 250.w,
                    child: TextField(
                      decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                        ),
                        hintText: "Search chat",
                        hintStyle: AppTextStyles.hintStyle(),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50.r),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Icon(Icons.more_horiz, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                "Today",
                style: AppTextStyles.w4s14().copyWith(color: Colors.black),
              ),
              SizedBox(height: 10.h),

              for (int i = 0; i < 5; i++)
                GestureDetector(
                  onTap: () {
                    Get.toNamed(RoutesName.chatScreen);
                  },
                  child: ListTile(
                    contentPadding: EdgeInsetsGeometry.all(0),
                    visualDensity: VisualDensity(horizontal: 2, vertical: 2),
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(ImageConst.onboardingBg),
                      radius: 30.r,
                    ),
                    title: Text("Sarah Walter", style: AppTextStyles.w5s14()),
                    subtitle: Text(
                      "Yes, thanks!",
                      style: AppTextStyles.w4s14(),
                    ),
                  ),
                ),
              SizedBox(height: 10.h),

              Text(
                "Yesterday",
                style: AppTextStyles.w4s14().copyWith(color: Colors.black),
              ),
              SizedBox(height: 10.h),
              for (int i = 0; i < 5; i++)
                GestureDetector(
                  onTap: () {
                    Get.toNamed(RoutesName.chatScreen);
                  },
                  child: ListTile(
                    contentPadding: EdgeInsetsGeometry.all(0),
                    visualDensity: VisualDensity(horizontal: 2, vertical: 2),
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(ImageConst.onboardingBg),
                      radius: 30.r,
                    ),
                    title: Text("Sarah Walter", style: AppTextStyles.w5s14()),
                    subtitle: Text(
                      "Yes, thanks!",
                      style: AppTextStyles.w4s14(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
