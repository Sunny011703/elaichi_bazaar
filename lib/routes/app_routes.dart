import 'package:go_router/go_router.dart';
import 'package:inox_project/presentation/dash_board/dash_board_screen.dart';
import 'package:inox_project/presentation/view/auth/login_screen.dart';
import 'package:inox_project/presentation/view/auth/register_screen.dart';
import 'package:inox_project/presentation/view/home/detail_screen.dart';
import 'package:inox_project/presentation/view/home/widget/add_to_cart_screen.dart';
import 'package:inox_project/presentation/view/home/widget/check_out_screen.dart';
import 'package:inox_project/presentation/view/splash/splash_screen.dart';
import 'route_names.dart';

class AppRoutes {
  AppRoutes._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    routes: _routes,
  );
  static final List<GoRoute> _routes = [
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: RouteNames.register,
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: RouteNames.dashboard,
      builder: (context, state) => const DashBoardScreen(),
    ),
    GoRoute(
      path: RouteNames.itemDetails,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return DetailScreen(
          productImage: extra?['productImage'] ?? '',
          productName: extra?['productName'] ?? 'Product Name',
          productPrice: extra?['productPrice'] ?? '0',
        );
      },
    ),
    GoRoute(
      path: RouteNames.order,
      builder: (context, state) => const AddToCartScreen(),
    ),
    GoRoute(
      path: RouteNames.checkOut,
      builder: (context, state) => const CheckOutScreen(),
    ),
  ];
}