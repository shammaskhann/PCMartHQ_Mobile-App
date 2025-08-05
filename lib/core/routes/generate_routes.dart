import 'package:flutter/material.dart';
import 'package:pcmarthq/core/constants/app_routes.dart';
import 'package:pcmarthq/presentation/screens/auth/login/login_screen.dart';
import 'package:pcmarthq/presentation/screens/home/home_screen.dart';
import 'package:pcmarthq/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:pcmarthq/presentation/screens/splash/splash_screen.dart';

class GenerateRoutes {
  Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/onboarding':
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case RoutesConstant.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
