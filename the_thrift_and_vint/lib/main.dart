import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'theme.dart';
import 'widgets/common.dart';

void main() => runApp(const MyApp());

class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const dashboard = '/dashboard';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: kAppName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: Routes.splash,
      routes: {
        Routes.splash: (_) => const SplashPage(),
        Routes.onboarding: (_) => const OnboardingPage(),
        Routes.login: (_) => const LoginPage(),
        Routes.signup: (_) => const SignupPage(),
        Routes.dashboard: (_) => const DashboardPage(),
      },
    );
  }
}
