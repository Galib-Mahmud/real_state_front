import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:realstate/core/consts/app_colors.dart';
import 'package:realstate/routes/routes_name.dart';
import 'package:realstate/widgets/custom_button.dart';

import '../../../core/styles/text_styles.dart';

class AgentProfileScreen extends StatelessWidget {
  const AgentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Agent profile", style: AppTextStyles.wbs22()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.h),
            // Profile image
            CircleAvatar(
              radius: 50.r,
              backgroundImage: const NetworkImage(
                "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde",
              ),
            ),
            SizedBox(height: 10.h),

            // Verified badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.yellow[700],
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.verified, size: 18, color: Colors.black),
                  SizedBox(width: 4),
                  Text(
                    "Verified agent",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),

            // Name and location
            Text("Sarah Walter", style: AppTextStyles.wbs22()),
            Text("Miami, FL", style: AppTextStyles.subtitleStyle()),

            SizedBox(height: 15.h),
            // Follow button
            CustomButton(
              title: "Follow",
              onPress: () {},
              width: 100,
              height: 30,
            ),

            SizedBox(height: 25.h),

            // Agent details
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Agent Details", style: AppTextStyles.wbs22()),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "With over 7 years of experience, I specialize in family homes, downtown apartments, and oceanfront properties across South Florida. I combine market expertise with a personal touch to help you buy or sell confidently.",
                style: AppTextStyles.subtitleStyle(),
              ),
            ),

            SizedBox(height: 20.h),

            // Average rating
            Row(
              children: [
                Text("Average rating", style: AppTextStyles.w5s14()),
                const Spacer(),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 18),
                    SizedBox(width: 4),
                    Text("4.9 (320)", style: AppTextStyles.w5s14()),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15.h),

            // Languages
            Row(
              children: [
                Text("Languages", style: AppTextStyles.w5s14()),
                const Spacer(),
                Text("English, Spanish", style: AppTextStyles.w5s14()),
              ],
            ),
            SizedBox(height: 25.h),

            // Active listing header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Active listing", style: AppTextStyles.wbs22()),
                Text("24 >", style: AppTextStyles.subtitleStyle()),
              ],
            ),
            SizedBox(height: 10.h),

            // Listing Card
            for (int i = 0; i < 5; i++)
              GestureDetector(
                onTap: () => Get.toNamed(RoutesName.propertyDetails),
                child: Container(
                  margin: EdgeInsets.only(bottom: 10.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15.r),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // 👇 Make the image section responsive
                      LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth > 600) {
                            return Expanded(
                              // adjust this to control image width ratio
                              child: ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(15.r),
                                  bottomLeft: Radius.circular(15.r),
                                ),
                                child: Image.network(
                                  "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
                                  height: 100,
                                  width: 200,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            );
                          }
                          return Expanded(
                            flex: 1, // adjust this to control image width ratio
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15.r),
                                bottomLeft: Radius.circular(15.r),
                              ),
                              child: Image.network(
                                "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
                                height: 100,
                                width: 200,
                                fit: BoxFit.fill,
                              ),
                            ),
                          );
                        },
                      ),

                      // 👇 Text section
                      Expanded(
                        flex: 4, // controls the text section width
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Flat / apartment for sale in plaza España, 12",
                                style: AppTextStyles.buttonTextStyle(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4.h),
                              Text("€692,000", style: AppTextStyles.w5s14()),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 25.h),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomButton(
              height: 30,
              width: 200,
              title: "Schedule a Call",
              onPress: () {},
              backgroundColor: Colors.black,
              textColor: Colors.white,
            ),
            SizedBox(width: 10.w),
            CustomButton(
              height: 30,
              width: 200,
              title: "Send a message",
              onPress: () {},
            ),
          ],
        ),
      ),
    );
  }
}
