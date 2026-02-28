import 'package:go_router/go_router.dart';
import 'package:note_app/feauture/presenation/view/pages/home/home_screen.dart';
import 'package:note_app/feauture/presenation/view/pages/splash/splash_screen.dart';

class AppRouter{

  static final GoRouter router = GoRouter(
    initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => SplashScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => HomeScreen(),
        ),
      ]);
}