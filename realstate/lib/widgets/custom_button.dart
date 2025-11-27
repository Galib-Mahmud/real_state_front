import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/consts/app_colors.dart';
import '../core/styles/text_styles.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final VoidCallback? onPress;

  const CustomButton({
    super.key,
    required this.title,
    this.backgroundColor = AppColors.primaryBlue,
    this.textColor,
    this.width = double.infinity,
    this.height = 40,
    this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return SizedBox(
            height: height!.h,
            width: width ?? 300,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
              onPressed: onPress,
              child: Text(
                title,
                style: AppTextStyles.buttonTextStyle().copyWith(
                  color: textColor ?? Colors.black,
                ),
              ),
            ),
          );
        }
        return SizedBox(
          height: height!.h,
          width: width ?? 300,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
            onPressed: onPress,
            child: Text(
              title,
              style: AppTextStyles.buttonTextStyle().copyWith(
                color: textColor ?? Colors.black,
              ),
            ),
          ),
        );
      },
    );
  }
}
