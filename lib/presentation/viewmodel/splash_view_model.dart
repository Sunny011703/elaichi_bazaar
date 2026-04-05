import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:inox_project/routes/navigation_helper.dart';

class SplashViewModel extends ChangeNotifier {

  late AnimationController controller;
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;

  bool isInitialized = false;

  late Animation<Offset> textSlideAnimation;
  late Animation<Offset> imageSlideAnimation;

  void init(TickerProvider vsync, BuildContext context) {

    controller = AnimationController(
      vsync: vsync,
      duration: const Duration(seconds: 2),
    );

    scaleAnimation = Tween(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
    );

    fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeIn),
    );

    textSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );

    imageSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );

    controller.forward();

    isInitialized = true;
    notifyListeners();


    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) {
        NavigationHelper.goToLogin(context);
      }
    });
  }
  void disposeController() {
    controller.dispose();
  }
}

