import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/presentation/view/category/category_screen.dart';
import 'package:inox_project/presentation/view/home/home_screen.dart';
import 'package:inox_project/presentation/view/profile/profile_screen.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';

import '../../core/constants/app_colors.dart' show AppColors;

class DashBoardScreen extends StatefulWidget {
  final int initialIndex;
  const DashBoardScreen({super.key,this.initialIndex = 0});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> with SingleTickerProviderStateMixin{
  int selectedIndex = 0;
  DateTime? lastBackPressTime;

  ScrollController scrollController = ScrollController();
  bool isVisible = true;

  late AnimationController iconController;
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;


  List<Widget> screens = [
    HomeScreen(),
    CategoryScreen(),
    ProfileScreen(),
    // CompaignScreen(),
    // ExploreScreen(),
  ];

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;

    scrollController.addListener(() {
      if (scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (isVisible) setState(() => isVisible = false);
      } else if (scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        if (!isVisible) setState(() => isVisible = true);
      }
    });

    iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: iconController,
        curve: Curves.easeOutBack,
      ),
    );

    fadeAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: iconController,
        curve: Curves.easeIn,
      ),
    );
    iconController.forward();
  }


  @override
  void dispose() {
    scrollController.dispose();
    iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        handleBackPress();
      },
      child: Scaffold(
        body: NotificationListener<UserScrollNotification>(
          onNotification: (notification) {
            if (notification.direction == ScrollDirection.reverse) {
              if (isVisible) setState(() => isVisible = false);
            } else if (notification.direction == ScrollDirection.forward) {
              if (!isVisible) setState(() => isVisible = true);
            }
            return true;
          },
          child: screens[selectedIndex],
        ),

        bottomNavigationBar: SafeArea(
          child: AnimatedContainer(
            duration: Duration(milliseconds: 250),
            height: isVisible ?  kBottomNavigationBarHeight: 0,
            curve: Curves.easeInOut,
            child: AnimatedOpacity(
              duration: Duration(milliseconds: 250),
              opacity: isVisible ? 1 : 0,
              child: Transform.translate(
                offset: Offset(0, isVisible ? 0 : 8),
                child: buildBottomNavBar(),
              ),
            ),
          ),
        ),

      ),
    );
  }

  ///>> ---------------------- BACK PRESS HANDLER ----------------------
  Future<void> handleBackPress() async {
    final now = DateTime.now();

    // 1️⃣ Home tab par lao
    if (selectedIndex != 0) {
      setState(() {
        selectedIndex = 0;
      });
      return;
    }

    // 2️⃣ First back → toast
    if (lastBackPressTime == null ||
        now.difference(lastBackPressTime!) > const Duration(seconds: 2)) {
      lastBackPressTime = now;

      // Utils.toastMessage(
      //   "Press Back again to Exit",
      //   type: ToastType.warning,
      // );
      return;
    }
    SystemNavigator.pop();
  }

  // ---------------------- YOUR ORIGINAL BOTTOM NAV BAR ----------------------

  Widget buildBottomNavBar() {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 10.r,
              offset: Offset(0, -2.h),
            ),
          ],
        ),
        child: Row(
          children: [
            navItem(
              image: AppAssets.home,
              activeImage: AppAssets.hemeAct,
              index: 0,
              label: "Home",
            ),
            navItem(
              image: AppAssets.item,
              activeImage: AppAssets.itemAct,
              index: 1,
              label: "Category",
            ),
            navItem(
              image: AppAssets.profile,
              activeImage: AppAssets.profileAct,
              index: 2,
              label: "Profile",
            ),

          ],
        ),
      ),
    );
  }


  Widget navItem({
    required String image,
    required String activeImage,
    required int index,
    required String label,
  }) {
    bool isActive = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (selectedIndex != index) {
            setState(() => selectedIndex = index);
            iconController.forward(from: 0);
          }
        },
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  height: 3.h,
                  width: 55.w,
                  margin: EdgeInsets.only(bottom: 4.h),
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                AnimatedBuilder(
                  animation: iconController,
                  builder: (context, child) {
                    final scale = isActive ? scaleAnimation.value : 1.0;
                    final opacity = isActive ? fadeAnimation.value : 1.0;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: scale,
                          child: Opacity(
                            opacity: opacity,
                            child: Image.asset(
                              isActive ? activeImage : image,
                              height: 24.sp,
                              width: 24.sp,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        // Transform.scale(
                        //   scale: scale,
                        //   child: Opacity(
                        //     opacity: opacity,
                        //     child: CustomText(label,
                        //       fontSize: isActive ? 13.sp : 11.sp,
                        //       maxLines: 1,
                        //       overflow: TextOverflow.ellipsis,
                        //       color: isActive ? AppColors.primary : Colors.grey,
                        //     ),
                        //   ),
                        // ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


}
