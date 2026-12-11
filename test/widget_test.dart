import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghar_sewa/app.dart';
import 'package:ghar_sewa/pages/dashboard_page.dart';
import 'package:ghar_sewa/pages/login_page.dart';
import 'package:ghar_sewa/theme/app_theme.dart';
import 'package:ghar_sewa/widgets/gharsewa_components.dart';

void main() {
  testWidgets('Splash screen displays branding and advances to onboarding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GharSewaApp());

    expect(find.text('GharSewa'), findsOneWidget);
    expect(find.text('Home services made easy'), findsOneWidget);
    expect(find.text('v1.0.0 • Kathmandu, Nepal'), findsOneWidget);

    final screenCenterX = tester.getSize(find.byType(Scaffold)).width / 2;
    final logoCenterX = tester.getCenter(find.byType(GharSewaLogo)).dx;
    expect(logoCenterX, closeTo(screenCenterX, 1.0));

    await tester.pump(const Duration(milliseconds: 5000));
    expect(find.text('Home services made easy'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Trusted Experts at Your Doorstep'), findsOneWidget);
  });

  testWidgets('Onboarding walks through 3 pages and navigates to login',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GharSewaApp(initialRoute: AppRoutes.onboarding),
    );

    expect(find.text('Trusted Experts at Your Doorstep'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Clear Rates Before You Book'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Fast Booking, Pay Your Way'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('Login submits to empty dashboard page',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GharSewaApp(initialRoute: AppRoutes.login),
    );

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text("Nepal's Verified Technicians"), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'sita.sharma@gmail.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Pass123!');

    await tester.ensureVisible(find.text('Log In'));
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.byType(DashboardPage), findsOneWidget);
    expect(find.byType(Placeholder), findsNothing);
  });

  testWidgets('Signup switches account type and redirects to login',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GharSewaApp(initialRoute: AppRoutes.signup),
    );

    expect(find.text('Create Account'), findsNWidgets(2));
    expect(find.text('Customer'), findsOneWidget);
    expect(find.text('Service Pro'), findsOneWidget);

    await tester.tap(find.text('Service Pro'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Sita Sharma');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'sita.sharma@gmail.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '9800045000');
    await tester.enterText(find.byType(TextFormField).at(3), 'Pass123!');
    await tester.enterText(find.byType(TextFormField).at(4), 'Pass123!');

    final createBtn = find.widgetWithText(ElevatedButton, 'Create Account');
    await tester.ensureVisible(createBtn);
    await tester.tap(createBtn);
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('Dashboard renders empty background only',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GharSewaApp(initialRoute: AppRoutes.dashboard),
    );

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, AppColors.background);
    expect(scaffold.body, isNull);
    expect(find.byType(Placeholder), findsNothing);
  });
}
