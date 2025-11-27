import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/styles/text_styles.dart';

class SearchPreferenceScreen extends StatefulWidget {
  const SearchPreferenceScreen({super.key});

  @override
  State<SearchPreferenceScreen> createState() => _SearchPreferenceScreenState();
}

class _SearchPreferenceScreenState extends State<SearchPreferenceScreen> {
  bool _petFriendly = false;
  bool _parking = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text(
          "Search preferences",
          style: AppTextStyles.buttonTextStyle(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Where would you love to live?",
                      style: AppTextStyles.buttonTextStyle(),
                    ),
                    Text(
                      "Let’s match you right",
                      style: AppTextStyles.w4s14().copyWith(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              // Preference items
              SearchPreferenceItem(
                title: "Preferred Locations",
                subtitle: "Miami",
              ),
              SizedBox(height: 16.h),
              SearchPreferenceItem(
                title: "Budget Range",
                subtitle: "€2500 - €5000",
              ),
              SizedBox(height: 16.h),
              SearchPreferenceItem(
                title: "Property Type",
                subtitle: "Studio",
              ),
              SizedBox(height: 16.h),
              SearchPreferenceItem(
                title: "Pet Friendly",
                subtitle: "",
                showToggle: true,
                toggleValue: _petFriendly,
                onToggleChanged: (value) => setState(() {
                  _petFriendly = value;
                }),
              ),
              SizedBox(height: 16.h),
              SearchPreferenceItem(
                title: "Parking",
                subtitle: "",
                showToggle: true,
                toggleValue: _parking,
                onToggleChanged: (value) => setState(() {
                  _parking = value;
                }),
              ),
              SizedBox(height: 16.h),
              SearchPreferenceItem(
                title: "Move-in date range",
                subtitle: "Within next week",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchPreferenceItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showToggle;
  final bool toggleValue;
  final ValueChanged<bool>? onToggleChanged;

  const SearchPreferenceItem({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
    this.showToggle = false,
    this.toggleValue = false,
    this.onToggleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.w5s14()),
          showToggle
              ? Switch(
            value: toggleValue,
            trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
            onChanged: onToggleChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: Colors.grey.withOpacity(0.4),
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey.withOpacity(0.3),
          )
              : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(subtitle, style: AppTextStyles.w4s14()),
              const SizedBox(width: 6),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
