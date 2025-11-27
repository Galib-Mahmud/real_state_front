import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/routes/routes_name.dart';

import '../../../core/styles/text_styles.dart';

class FollowedAgentsScreen extends StatelessWidget {
  const FollowedAgentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            children: [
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
                        hintText: "Search agents",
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
                  GestureDetector(
                    onTap: () => showAgentFilterSheet(context),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.r),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Icon(Icons.more_horiz, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              for (int i = 0; i < 10; i++)
                GestureDetector(
                  onTap: () {
                    Get.toNamed(RoutesName.agentDetails);
                  },
                  child: ListTile(
                    contentPadding: EdgeInsetsGeometry.all(0),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage(ImageConst.onboardingBg),
                    ),
                    title: Text("Sarah Walter", style: AppTextStyles.w5s14()),
                    subtitle: Text(
                      "Miami, FL",
                      style: AppTextStyles.w5s14().copyWith(color: Colors.grey),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> showAgentFilterSheet(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        // State inside bottom sheet
        return StatefulBuilder(
          builder: (context, setState) {
            // Example checkbox states
            Map<String, bool> languages = {
              "English": true,
              "Spanish": false,
              "Spain": true,
              "French": false,
            };
            Map<String, bool> specialization = {
              "Residential": false,
              "Rents": false,
              "Commercial": true,
            };

            return Padding(
              padding: EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Filter", style: AppTextStyles.wbs22()),
                        TextButton(
                          onPressed: () {
                            // reset all
                            setState(() {
                              languages.updateAll((key, value) => false);
                              specialization.updateAll((key, value) => false);
                            });
                          },
                          child: Text(
                            "Reset",
                            style: AppTextStyles.subtitleStyle(),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    // Location filter
                    _filterRow(
                      icon: Icons.location_on_outlined,
                      title: "Location",
                      value: "Nearby",
                      onTap: () {},
                    ),
                    SizedBox(height: 10),

                    // Sort filter
                    _filterRow(
                      icon: Icons.sort_rounded,
                      title: "Sort",
                      value: "Best",
                      onTap: () {},
                    ),

                    SizedBox(height: 20.h),

                    // Languages spoken
                    Text("Languages spoken", style: AppTextStyles.wbs22()),
                    SizedBox(height: 8.h),
                    Column(
                      children: languages.entries.map((entry) {
                        return CheckboxListTile(
                          value: entry.value,
                          onChanged: (val) {
                            setState(() {
                              languages[entry.key] = val!;
                            });
                          },
                          title: Text(entry.key),
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Colors.yellow[700],
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 10.h),

                    // Specialization
                    Text("Specialization", style: AppTextStyles.wbs22()),
                    SizedBox(height: 8.h),
                    Column(
                      children: specialization.entries.map((entry) {
                        return CheckboxListTile(
                          value: entry.value,
                          onChanged: (val) {
                            setState(() {
                              specialization[entry.key] = val!;
                            });
                          },
                          title: Text(
                            entry.key,
                            style: AppTextStyles.buttonTextStyle(),
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Colors.yellow[700],
                        );
                      }).toList(),
                    ),

                    SizedBox(height: 30),

                    // Apply button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                        ),
                        child: Text(
                          "Apply Filters",
                          style: AppTextStyles.buttonTextStyle().copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Helper widget for the top filter rows
  Widget _filterRow({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(width: 10),
            Expanded(
              child: Text(title, style: AppTextStyles.buttonTextStyle()),
            ),
            Text(value, style: AppTextStyles.subtitleStyle()),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
