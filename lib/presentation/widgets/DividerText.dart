import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';

class DividerText extends StatelessWidget {
  final String text;
  final Color? color;
  final double? thickness;

  const DividerText({
    super.key,
    required this.text,
    this.color,
    this.thickness,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: color ?? AppColors.textLight,
            thickness: thickness ?? 0.5,
          ),
        ),

        SizedBox(width: 10.w),

        CustomText(
          text,
          color: color ?? AppColors.textLight,
          fontSize: 12.sp,
        ),

        SizedBox(width: 10.w),

        Expanded(
          child: Divider(
            color: color ?? AppColors.textLight,
            thickness: thickness ?? 0.5,
          ),
        ),
      ],
    );
  }
}