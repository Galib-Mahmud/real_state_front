import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realstate/routes/routes_name.dart';

import '../../../core/styles/text_styles.dart';

class AiMessageHistoryScreen extends StatelessWidget {
  const AiMessageHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(RoutesName.aiChat);
        },
        backgroundColor: Colors.yellow,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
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

              AiChatCardTile(
                title: "Saving listing",
                subtitle: "Listings saved to your Favorites! ❤️",
              ),
              AiChatCardTile(
                title: "Flat / apartment for sale in plaza España",
                subtitle:
                    "Let’s begin with your documents. You can upload them now or schedule it later.",
              ),
              AiChatCardTile(
                title: "Apartment under €1,500",
                subtitle: "Perfect! I’ve found 5 options that match:",
              ),
              Text(
                "Yesterday",
                style: AppTextStyles.w4s14().copyWith(color: Colors.black),
              ),
              SizedBox(height: 10.h),
              AiChatCardTile(
                title: "House with 2 bedrooms",
                subtitle:
                    "Got it! 🌴 I’m pulling up some listings near South Beach and North Beach. Do you need parking or pet-friendly units?",
              ),
              AiChatCardTile(
                title: "House investment",
                subtitle:
                    "Hmm, the place looks nice, but €692,000 for a 60m² apartment seems a bit pricey. Also, the price trend shown is for studios in a different area (JVC), so it's not a perfect match. ",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AiChatCardTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const AiChatCardTile({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsetsGeometry.all(0),
      leading: Container(
        padding: EdgeInsetsGeometry.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.dm),
          border: Border.all(color: Colors.grey),
        ),
        child: Icon(Icons.message_outlined),
      ),
      title: Text(title, style: AppTextStyles.w5s14()),
      subtitle: Text(subtitle, style: AppTextStyles.w4s14()),
    );
  }
}
