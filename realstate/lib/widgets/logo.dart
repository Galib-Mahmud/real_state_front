import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/consts/image_consts.dart';

Widget logo() => Container(
  padding: EdgeInsetsGeometry.only(top: 50, left: 20),
  height: 400.h,
  width: double.infinity.h,
  decoration: BoxDecoration(
    image: DecorationImage(
      fit: BoxFit.cover,
      image: AssetImage(ImageConst.onboardingBg),
    ),
  ),
  child: Align(
    alignment: AlignmentGeometry.topLeft,
    child: Image.asset(height: 50, width: 150, ImageConst.logo),
  ),
);
