import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final double? height;

  const AuthHeader({
    super.key,
    required this.title,
    required this.icon,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 180.h,
      width: double.infinity,
      padding: EdgeInsets.only(top: 60.h),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40.r),
          bottomRight: Radius.circular(40.r),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 40.sp,
          ),

          SizedBox(height: 10.h),

          CustomText(
            title,
            fontSize: 22.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          SizedBox(height: 20.h)
        ],
      ),
    );
  }
}