import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/core/styles/text_styles.dart';
import 'package:realstate/routes/routes_name.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: size.height * 0.08),

              /// Profile Image with badges
              Align(
                alignment: Alignment.center,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Profile Image
                    Container(
                      height: isTablet ? 130 : 100,
                      width: isTablet ? 130 : 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          ImageConst.onboardingBg,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Edit Button
                    Positioned(
                      right: -8,
                      top: -8,
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.black87,
                          size: 22,
                        ),
                      ),
                    ),

                    // Verified Badge
                    Positioned(
                      bottom: -14,
                      left: -20,
                      right: -20,
                      child: Center(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          // ✅ allow horizontal scroll if needed
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: const Color(0xFF9BDEE8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.verified,
                                  color: Colors.black,
                                  size: 16,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Verified user",
                                  style: AppTextStyles.w4s14().copyWith(
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  softWrap: false,
                                  overflow: TextOverflow
                                      .visible, // ✅ never hides or truncates
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),
              Text("John Walker", style: AppTextStyles.buttonTextStyle()),

              // Profile Options
              ProfileSettingItem(
                leading: Icons.search,
                title: 'Search Preferences',
                onPress: () => Get.toNamed(RoutesName.searchPreference),
              ),
              ProfileSettingItem(
                leading: Icons.line_weight_rounded,
                title: 'Activity Log',
                onPress: () {},
              ),
              ProfileSettingItem(
                leading: Icons.settings,
                title: 'Account & Settings',
                onPress: () => Get.toNamed(RoutesName.accountSettings),
              ),
              ProfileSettingItem(
                leading: Icons.home_outlined,
                title: 'Renter Hub',
                onPress: () {},
              ),
              ProfileSettingItem(
                leading: Icons.visibility_off,
                title: 'Privacy Portal',
                onPress: () => Get.toNamed(RoutesName.privacyPortal),
              ),
              ProfileSettingItem(
                leading: Icons.my_library_books_outlined,
                title: 'Terms of Use',
                onPress: () => Get.toNamed(RoutesName.termsOfUse),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileSettingItem extends StatelessWidget {
  final IconData leading;
  final String title;
  final VoidCallback onPress;

  const ProfileSettingItem({
    super.key,
    required this.leading,
    required this.title,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey),
        ),
        child: Icon(leading, color: Colors.black87),
      ),
      title: Text(title, style: AppTextStyles.w5s14()),
      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}
