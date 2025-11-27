import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realstate/core/styles/text_styles.dart';

class CustomTextField extends StatefulWidget {
  final String title;
  final IconData prefixIcon;
  final bool isPasswordField;

  const CustomTextField({
    super.key,
    required this.title,
    required this.prefixIcon,
    this.isPasswordField = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return SizedBox(
            width: 300,
            child: TextField(
              obscureText: widget.isPasswordField ? !showPassword : false,
              decoration: InputDecoration(
                prefixIcon: Icon(widget.prefixIcon),
                suffixIcon: widget.isPasswordField
                    ? IconButton(
                        icon: Icon(
                          showPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                      )
                    : null,
                label: Text(widget.title, style: AppTextStyles.hintStyle()),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
            ),
          );
        }
        return TextField(
          obscureText: widget.isPasswordField ? !showPassword : false,
          decoration: InputDecoration(

            prefixIcon: Icon(widget.prefixIcon),
            suffixIcon: widget.isPasswordField
                ? IconButton(
              icon: Icon(
                showPassword ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () {
                setState(() {
                  showPassword = !showPassword;
                });
              },
            )
                : null,
            label: Text(
              widget.title,
              style: AppTextStyles.hintStyle(),
            ),
            border: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(15.r),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(15.r),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.grey),
              borderRadius: BorderRadius.circular(15.r),
            ),
          ),
        );
      },
    );
  }
}
