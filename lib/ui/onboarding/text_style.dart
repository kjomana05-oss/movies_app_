import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/recources/app_colors.dart';

class AppTextStyles {
  static final TextStyle onboardingTitle_1 = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w500,
    color: AppColor.whiteColor,
    height: 1.2,
  );

  static final TextStyle onboardingDescription_1 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColor.whiteColor.withValues(alpha: 0.6),
    height: 1.4,
  );

  static final TextStyle onboardingTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColor.whiteColor,
    height: 1.2,
  );

  static final TextStyle onboardingDescription = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColor.whiteColor,
    height: 1.4,
  );
}
