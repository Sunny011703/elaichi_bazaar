import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/presentation/viewmodel/splash_view_model.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';
import 'package:provider/provider.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {

  late SplashViewModel vm;
  @override
  void initState() {
    super.initState();
    vm = context.read<SplashViewModel>();
    Future.microtask(() {
      vm.init(this, context);
    });
  }

  @override
  void dispose() {
    vm.disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SplashViewModel>();

    if (!provider.isInitialized) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      body: Stack(
        children: [

          Container(
            decoration:  BoxDecoration(
                gradient: AppColors.primaryGradient
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                SlideTransition(
                  position: provider.imageSlideAnimation,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50.r),
                    child: CustomImage(
                      image: AppAssets.splashImg,
                      isNetwork: false,
                      height: 150.h,
                    ),
                  ),
                ),
                FadeTransition(
                  opacity: provider.fadeAnimation,
                  child: SlideTransition(
                    position: provider.textSlideAnimation,
                    child: ScaleTransition(
                      scale: provider.scaleAnimation,
                      child: Column(
                        children: [
                          CustomText(
                            "🌿 Elaichi Bazaar",
                            fontSize: 26.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),

                          SizedBox(height: 10.h),

                          CustomText(
                            "Premium Cardamom Store",
                            fontSize: 14.sp,
                            color: Colors.white70,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}