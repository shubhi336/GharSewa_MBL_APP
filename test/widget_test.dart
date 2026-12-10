import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghar_sewa/app.dart';
import 'package:ghar_sewa/theme/app_theme.dart';

void main() {
  testWidgets('Splash screen displays branding and advances to onboarding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GharSewaApp());

    expect(find.text('GharSewa'), findsOneWidget);
    expect(find.text('Home services made easy'), findsOneWidget);
    expect(find.text('v1.0.0 • Kathmandu, Nepal'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    expect(find.text('Home services made easy'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1100));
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

  testWidgets('Login navigates to signup and submits to empty dashboard',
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

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Signup switches account type and submits to dashboard',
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

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Dashboard renders only the 4-tab navigation bar',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const GharSewaApp(initialRoute: AppRoutes.dashboard),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Bookings'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.calendar_today_rounded), findsOneWidget);
  });
}
