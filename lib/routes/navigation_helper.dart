import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';

class NavigationHelper {
  NavigationHelper._();

  static void goToLogin(BuildContext context) {
    context.go(RouteNames.login);
  }

  static void goToRegister(BuildContext context) {
    context.go(RouteNames.register);
  }

  static void goToDashboard(BuildContext context) {
    context.go(RouteNames.dashboard);
  }

  static void goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RouteNames.dashboard); // fallback 🔥
    }
  }

  static void goToItemDetails(
      BuildContext context, {
        required String productImage,
        required String productName,
        required String productPrice,
      }) {
    context.push( // ✅ correct
      RouteNames.itemDetails,
      extra: {
        'productImage': productImage,
        'productName': productName,
        'productPrice': productPrice,
      },
    );
  }

  static void goToOrder(BuildContext context) {
    context.push(RouteNames.order); // ✅ FIXED
  }

  static void goToCheckOut(BuildContext context) {
    context.push(RouteNames.checkOut); // ✅ FIXED
  }
}