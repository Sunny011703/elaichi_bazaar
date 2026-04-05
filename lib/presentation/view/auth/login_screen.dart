import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/core/utils/toast_service.dart';
import 'package:inox_project/presentation/viewmodel/auth_view_model.dart';
import 'package:inox_project/presentation/widgets/AuthHeader.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/presentation/widgets/DividerText.dart';
import 'package:inox_project/presentation/widgets/custom_button.dart';
import 'package:inox_project/presentation/widgets/custom_textfield.dart';
import 'package:inox_project/presentation/widgets/social_button.dart';
import 'package:inox_project/routes/navigation_helper.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {


  @override
  Widget build(BuildContext context) {
    final authVM = context.watch<AuthViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [

          AuthHeader(
            title: "Welcome Back",
            icon: Icons.spa,
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 60.h),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomTextField(
                          controller: authVM.mobileNumberController,
                          hintText: "Enter your mobile no.",
                          prefixIcon: Icons.call,
                          maxLength:10,
                          keyboardType: TextInputType.number,

                        ),

                        SizedBox(height: 15.h),

                        CustomTextField(
                          controller: authVM.passwordController,
                          hintText: "Password",
                          maxLength: 6,
                          prefixIcon: Icons.lock,
                          isPassword: true,
                        ),

                        SizedBox(height: 20.h),

                        CustomButton(
                          text: "Login",
                          disabledColor: AppColors.secondary,
                          disabled: authVM.passwordController.text.isEmpty,
                          onTap: () async{
                            if (authVM.mobileNumberController.text.isEmpty) {
                              ToastService.show(context, "Please enter the number",
                                  type: ToastType.normal);
                              return;
                            }

                            if (authVM.passwordController.text.isEmpty) {
                              ToastService.show(context, "Please enter the password",
                                  type: ToastType.normal);
                              return;
                            }
                            NavigationHelper.goToDashboard(context);
                          },
                        ),

                        SizedBox(height: 15.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText("Don't have an account? "),
                            InkWell(
                              onTap: (){
                                NavigationHelper.goToRegister(context);
                              },
                              child: CustomText(
                                "Register",
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),
                  DividerText(
                    text: "Or sign in with",
                  ),
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      // color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.black12,
                      //     blurRadius: 10,
                      //     offset: const Offset(0, 4),
                      //   ),
                      // ],
                    ),
                    child: Column(
                      children: [
                        SocialButton(
                          text: "Continue with Google",
                          imagePath: AppAssets.googleIcon,
                          onTap: () {
                            // Google login logic
                          },
                        ),
                        SizedBox(height: 15.h),
                        SocialButton(
                          text: "Continue with Apple",
                          imagePath: AppAssets.appleIcon,
                          onTap: () {
                            // Google login logic
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}