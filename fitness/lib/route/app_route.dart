import 'package:fitness/dashboard/presenter/screen/dashboard_home.dart';
import 'package:fitness/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class AppRoute {
  static const String splash = '/splash';
  static const String home = '/';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const DashboardHome());
      default:
        return MaterialPageRoute(builder: (_) => Container());
    }
  }
}
