import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isLoading;

  final Color? textColor;
  final Color? disabledColor;
  final bool disabled;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.textColor,
    this.disabledColor,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = disabled || isLoading;

    return InkWell(
      onTap: isDisabled ? null : onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        width: double.infinity,
        height: 40.h,
        decoration: BoxDecoration(
          gradient: isDisabled ? null : AppColors.primaryGradient,
          color: isDisabled
              ? (disabledColor ?? Colors.grey)
              : null,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: isLoading
              ? LoadingAnimationWidget.staggeredDotsWave(
            color: Colors.white,
            size: 28,
          ):CustomText(
            text,
                color: textColor ??
                    (isDisabled ? Colors.white70 : Colors.white),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}