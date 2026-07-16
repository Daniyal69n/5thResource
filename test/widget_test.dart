import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fifth_resource_recruit/main.dart';
import 'package:fifth_resource_recruit/screens/onboarding/onboarding_screen.dart';
import 'package:fifth_resource_recruit/screens/login/login_screen.dart';

void main() {
  testWidgets('App launches splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FifthResourceApp());
    expect(find.text('Recruitment Management System'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('Onboarding shows first page and navigates to login',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: OnboardingScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Find the Right Talent Faster'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
