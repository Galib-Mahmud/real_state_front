import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:realstate/core/styles/text_styles.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        actions: [
          Container(
            padding: EdgeInsets.all(5),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50.r),
              border: Border.all(color: Colors.grey),
            ),
            child: const Icon(Icons.more_horiz, color: Colors.grey),
          ),
        ],
      ),

      // 🔹 The main layout
      body: Column(
        children: [
          // Scrollable top content
          Expanded(
            child: SingleChildScrollView(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        color: Colors.black,
                        size: 64,
                      ),
                      Text(
                        textAlign: TextAlign.center,
                        "Hi, how can I help you with?",
                        style: AppTextStyles.titleStyle(),
                      ),
                      Text(
                        "Smart property search powered by AI",
                        style: AppTextStyles.subtitleStyle().copyWith(
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // Capsule rows (2, 2, 1 layout)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CapsuleItem(title: "Under €1,500"),
                          SizedBox(width: 10.w),
                          CapsuleItem(title: "With balcony"),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CapsuleItem(title: "2+ Bedrooms"),
                          SizedBox(width: 10.w),
                          CapsuleItem(title: "Near Miami Beach"),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [CapsuleItem(title: "Pet-friendly")],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 🔹 Fixed TextField at bottom
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Enter message",
                      hintStyle: AppTextStyles.hintStyle(),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.yellow,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.send, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CapsuleItem extends StatelessWidget {
  final String title;

  const CapsuleItem({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F2F4),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        title,
        style: AppTextStyles.w4s14().copyWith(color: Colors.black),
      ),
    );
  }
}
