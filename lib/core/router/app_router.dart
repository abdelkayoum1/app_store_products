import 'package:appstore/feature/home/presentation/screen/home_screen.dart';
import 'package:appstore/feature/login/views/login_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static const loginhome = '/';
  static const homescreen = '/homescreen';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => LoginScreen()),

      GoRoute(path: homescreen, builder: (context, state) => HomeScreen()),
    ],
  );
}
