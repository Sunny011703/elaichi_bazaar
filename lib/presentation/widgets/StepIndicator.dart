import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/presentation/view/profile/profile_screen.dart';

class StepIndicator extends StatelessWidget {
  final int step;
  final String label;
  final bool isActive;

  const StepIndicator({
    super.key,
    required this.step,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 30.w,
          height: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? Colors.green : Colors.grey.shade200,
            border: Border.all(
              color: isActive
                  ? Colors.green
                  : Colors.grey.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Center(
            child: CustomText(
              step.toString(),
              fontSize: 14.sp,
              color: isActive ? Colors.white : Colors.grey,
              fontWeight: FontWeight.bold,
            ),

          ),
        ),

        SizedBox(height: 6.h),
        CustomText(
            label,
           fontSize: 10.sp, color:isActive ? Colors.green : Colors.grey,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ],
    );
  }
}