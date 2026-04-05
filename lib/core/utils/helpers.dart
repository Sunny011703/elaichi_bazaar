// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:influnex/core/constants/app_colors.dart';
// import 'package:influnex/widgets/CustomButton.dart';
// import 'package:influnex/widgets/CustomText.dart';
// import 'package:inox_project/presentation/widgets/CustomText.dart';
// import 'package:intl/intl.dart';
// import 'package:lottie/lottie.dart';
//
// class Helper {
//
//   static void showCustomPopup({
//     required BuildContext context,
//     required String title,
//     required String message,
//     String? lottie,
//     String? image,
//     required String confirmText,
//     required String cancelText,
//     required VoidCallback onConfirm,
//   }) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20.r),
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(20.r),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 if (lottie != null)
//                   SizedBox(
//                     height: 120.h,
//                     child: Lottie.asset(lottie),
//                   )
//                 else if (image != null)
//                   Image.asset(
//                     image,
//                     height: 100.h,
//                   ),
//
//                 SizedBox(height: 10.h),
//
//                 CustomText(
//                   text: title,
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.bold,
//                 ),
//
//                 SizedBox(height: 8.h),
//
//                 CustomText(
//                   text: message,
//                   fontSize: 14.sp,
//                   textAlign: TextAlign.center,
//                   color: Colors.grey,
//                 ),
//
//                 SizedBox(height: 20.h),
//
//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                         child: CustomText(
//                           : cancelText,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(width: 10.w),
//
//                     Expanded(
//                       child: CustomButton(
//                         text: confirmText,
//                         onTap: onConfirm,   // ✅ FIX
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//
//   static Future<void> selectDate({
//     required BuildContext context,
//     required TextEditingController controller,
//   }) async {
//
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime(2000),
//       firstDate: DateTime(1950),
//       lastDate: DateTime.now(),
//
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//
//             colorScheme:  ColorScheme.light(
//               primary:AppColors.primary,
//               onPrimary: Colors.white,
//               onSurface: Colors.black,
//             ),
//
//             dialogTheme: DialogThemeData(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );
//     if (pickedDate != null) {
//       String formattedDate =
//       DateFormat('yyyy-MM-dd').format(pickedDate);
//
//       controller.text = formattedDate;
//     }
//   }
//
//
//
//
// }