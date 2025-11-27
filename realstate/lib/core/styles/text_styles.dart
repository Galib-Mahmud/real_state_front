import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextStyle titleStyle() => GoogleFonts.openSans(
    fontSize: 32,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );

  static TextStyle subtitleStyle() => GoogleFonts.openSans(
    fontSize: 16,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  static TextStyle buttonTextStyle() => GoogleFonts.openSans(
    fontSize: 16,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );

  static TextStyle w4s14() => GoogleFonts.openSans(
    fontSize: 14,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  static TextStyle w5s14() => GoogleFonts.openSans(
    fontSize: 14,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );

  static TextStyle hintStyle() => GoogleFonts.openSans(
    fontSize: 16,
    color: Colors.grey,
    fontWeight: FontWeight.w400,
  );

  static TextStyle wbs22() => GoogleFonts.openSans(
    fontSize: 22,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
}
