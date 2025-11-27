import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:realstate/features/profile/screens/search_preference_screen.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          "Account & Settings",
          style: AppTextStyles.buttonTextStyle(),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20.h,
            children: [
              SearchPreferenceItem(
                title: "Email",
                subtitle: "a***********@gmail.com",
              ),
              SearchPreferenceItem(
                title: "Phone Number",
                subtitle: "+1200000000000",
              ),
              SearchPreferenceItem(
                title: "Notification Preferences",
                subtitle: "",
              ),
              SearchPreferenceItem(title: "Change Password", subtitle: ""),
              SearchPreferenceItem(
                title: "Language & Region",
                subtitle: "ENG(US)",
              ),
              SearchPreferenceItem(
                title: "Ai Assistant behaviour",
                subtitle: "Passive mode",
              ),
              SearchPreferenceItem(
                title: "Dark Mode",
                subtitle: "",
                toggleValue: true,
                onToggleChanged: (value) {},
                showToggle: true,
              ),
              SearchPreferenceItem(title: "Delete Account", subtitle: ""),
            ],
          ),
        ),
      ),
    );
  }
}
