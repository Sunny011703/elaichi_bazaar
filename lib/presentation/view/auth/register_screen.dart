import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/core/helpers/dialog_helper.dart';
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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    final authVM = context.watch<AuthViewModel>();

    return Scaffold(
      body: Column(
        children: [

          AuthHeader(
            title: "Welcome Back",
            icon: Icons.spa,
          ),
          // SizedBox(height: 40.h),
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
                          controller: authVM.nameController,
                          hintText: "Full Name",
                          prefixIcon: Icons.person,
                        ),

                        SizedBox(height: 15.h),

                        CustomTextField(
                          controller: authVM.mobileController,
                          hintText: "Mobile Number",
                          prefixIcon: Icons.call,
                          maxLength: 10,
                          keyboardType: TextInputType.number,
                        ),

                        SizedBox(height: 15.h),

                        CustomTextField(
                          controller: authVM.passwordControllerReg,
                          hintText: "Password",
                          prefixIcon: Icons.lock,
                          isPassword: true,
                        ),

                        SizedBox(height: 15.h),

                        CustomTextField(
                          controller: authVM.confirmPasswordController,
                          hintText: "Confirm Password",
                          prefixIcon: Icons.lock,
                          isPassword: true,
                        ),

                        SizedBox(height: 20.h),

                        CustomButton(
                          text: "Register",
                          disabledColor: AppColors.secondary,
                          disabled: authVM.confirmPasswordController.text.isEmpty,
                          onTap: () async{
                            if (authVM.nameController.text.isEmpty) {
                              ToastService.show(context, "Please enter your name", type: ToastType.normal);
                              return;
                            }
                            if (authVM.mobileController.text.isEmpty) {
                              ToastService.show(context, "Please enter mobile number ", type: ToastType.normal);
                              return;
                            }
                            if (authVM.mobileController.text.length != 10) {
                              ToastService.show(context, "Enter valid 10 digit mobile number",type: ToastType.normal);
                              return ;
                            }
                            if (authVM.passwordControllerReg.text.isEmpty) {
                              ToastService.show(context, "Please enter password", type: ToastType.normal);
                              return;
                            }else if(authVM.passwordControllerReg.text.length < 6){
                              ToastService.show(context, "Password must be at least 6 characters", type: ToastType.normal);
                              return;
                            }

                            if (authVM.passwordControllerReg.text != authVM.confirmPasswordController.text) {
                              ToastService.show(context, "Passwords do not match", type: ToastType.normal);
                              return;
                            }
                            DialogHelper.showSuccess(
                              context: context,
                              message: "Registration successful!",
                            );
                          },
                        ),

                        SizedBox(height: 15.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText("Already have an account? "),
                            InkWell(
                              onTap: (){
                                NavigationHelper.goToLogin(context);
                              },
                              child: CustomText(
                                "Login",
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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
