import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tomato_ms/features/splash_welcome/welcome_screen.dart';

void main() {
  testWidgets('welcome screen lays out its content', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('THE CONNECTED SUPPLY CHAIN'), findsOneWidget);
    expect(find.text('Create an Account'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
