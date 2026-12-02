import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/recources/app_colors.dart';

class OnboardingButtons extends StatelessWidget {
  final String text;
  final bool showBack;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onBackPressed;

  const OnboardingButtons({
    super.key,
    required this.text,
    this.showBack = false,
    this.onPrimaryPressed,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          height: height * 0.059,
          child: ElevatedButton(
            onPressed: onPrimaryPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.yellowColor,
              foregroundColor: AppColor.blackColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        if (showBack) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: height * 0.059,
            child: OutlinedButton(
              onPressed: onBackPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColor.yellowColor,
                backgroundColor: Colors.transparent,
                side: BorderSide(color: AppColor.yellowColor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Back',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
