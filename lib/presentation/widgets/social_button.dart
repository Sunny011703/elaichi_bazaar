import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';

class SocialButton extends StatelessWidget {
  final String text;
  final String imagePath;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.text,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: double.infinity,
        height: 40.h,
        decoration: BoxDecoration(
          border: Border.fromBorderSide(BorderSide(color: AppColors.textLight,width: 0.5)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CustomImage(
              image: imagePath,
                height: 20.h,
                width: 25.h,
            ),
            SizedBox(width: 10.w),
            CustomText(
              text,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}