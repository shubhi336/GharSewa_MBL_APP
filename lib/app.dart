import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/pages/dashboard_page.dart';
import 'package:ghar_sewa/pages/login_page.dart';
import 'package:ghar_sewa/pages/onboarding_screen_page.dart';
import 'package:ghar_sewa/pages/signup_page.dart';
import 'package:ghar_sewa/pages/splash_screen_page.dart';
import 'package:ghar_sewa/theme/app_theme.dart';

/// Root GharSewa application widget defining theme and route transitions.
class GharSewaApp extends StatelessWidget {
  const GharSewaApp({
    super.key,
    this.initialRoute = AppRoutes.splash,
  });

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GharSewa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: initialRoute,
      onGenerateRoute: (settings) {
        final Widget page = switch (settings.name) {
          AppRoutes.splash => const SplashScreen(),
          AppRoutes.onboarding => const OnboardingScreen(),
          AppRoutes.login => const LoginPage(),
          AppRoutes.signup => const SignupPage(),
          AppRoutes.dashboard => const DashboardPage(),
          _ => const SplashScreen(),
        };

        return PageRouteBuilder<void>(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(milliseconds: 280),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: child,
            );
          },
        );
      },
    );
  }
}
