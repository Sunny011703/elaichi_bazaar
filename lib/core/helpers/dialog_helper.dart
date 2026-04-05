import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DialogHelper {

  static void showSuccess({
    required BuildContext context,
    String title = "Success",
    String message = "Operation successful",
    int seconds = 3,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {

        Future.delayed(Duration(seconds: seconds), () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          context.go("/login");
        });

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 60,
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static void showError({
    required BuildContext context,
    String title = "Error",
    String message = "Something went wrong",
    int seconds = 3,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {

        Future.delayed(Duration(seconds: seconds), () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        });

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error,
                  color: Colors.red,
                  size: 60,
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}