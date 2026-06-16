import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plant_propagation_app/splash_screen.dart';

// Create a minimalist Mock State provider container to test the splash architecture independently
class MockAppState extends InheritedWidget {
  final String currentLanguage;

  const MockAppState({
    super.key,
    required this.currentLanguage,
    required super.child,
  })
  @override
  bool updateShouldNotify(MockAppState oldWidget) => oldWidget.currentLanguage != currentLanguage;
}

void main() {
  testWidgets('Splash Screen sentence transition tracking test', (WidgetTester tester) async {
    // 1. Build our test element tree workspace environment wrapped in your State Provider if needed
    await tester.pumpWidget(
      const MaterialApp(
        home: MockAppState(
          currentLanguage: 'en',
          child: SplashScreen(),
        ),
      ),
    );

    // Verify the setup initializes and paints the Splash frame
    expect(find.byType(SplashScreen), findsOneWidget);

    // Verify that the system drops onto the default string safely
    expect(find.text('Preparing this...'), findsOneWidget);

    // 2. Drive structural clock framework steps forward by 1500 milliseconds (Step 2 text window)
    // Using pumpAndSettle ensures all microtasks and frame animations complete safely
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    expect(find.text('Preparing for you...'), findsOneWidget);

    // 3. Drive clock past final threshold metrics limits
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    expect(find.text('Almost ready...'), findsOneWidget);
  });
}