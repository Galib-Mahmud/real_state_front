import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:realstate/features/profile/screens/privacy_portal_screen.dart';

class TermsOfUsageScreen extends StatelessWidget {
  const TermsOfUsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text("Terms of use", style: AppTextStyles.buttonTextStyle()),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10.h,
            children: [
              ListTileItem(title: "General Terms"),
              ListTileItem(title: "Privacy Policy"),
              ListTileItem(title: "Community Guidelines"),
              ListTileItem(title: "User Responsibilities"),
              ListTileItem(title: "Landlord Responsibilities"),
              ListTileItem(title: "Use of AI & Disclaimers"),
              ListTileItem(title: "Contact Support about Terms"),
            ],
          ),
        ),
      ),
    );
  }
}
