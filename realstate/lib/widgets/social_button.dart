import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SocialButton extends StatelessWidget {
  final VoidCallback onPress;
  final String icon;

  const SocialButton({super.key, required this.onPress, required this.icon});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: Colors.grey),
        ),
        child: Image.asset(icon, height:40, width: 40),
      ),
    );
  }
}
