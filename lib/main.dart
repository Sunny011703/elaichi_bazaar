import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/presentation/viewmodel/auth_view_model.dart';
import 'package:inox_project/presentation/viewmodel/splash_view_model.dart';
import 'package:provider/provider.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/routes/app_routes.dart';

void main() async{
  runApp(const MyApp());
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {

        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => SplashViewModel()),
            ChangeNotifierProvider(create: (_) => AuthViewModel()),
          ],
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Elaichi Bazaar',
            routerConfig: AppRoutes.router,
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.background,
              fontFamily: 'Poppins',
            ),
          ),
        );
      },
    );
  }
}