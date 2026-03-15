import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:test_app/main.dart';

void main() {
  testWidgets('Test the welcome message functionality', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the text field exists
    expect(find.byKey(const Key('nameTextField')), findsOneWidget);

    // Verify that the button exists
    expect(find.byKey(const Key('submitButton')), findsOneWidget);

    // Enter text into the text field
    await tester.enterText(find.byKey(const Key('nameTextField')), 'Juan');
    await tester.pumpAndSettle();

    // Tap the button and trigger a frame
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    // Verify the message appears
    expect(find.byKey(const Key('messageText')), findsOneWidget);
    expect(find.text('¡Bienvenido, Juan!'), findsOneWidget);
  });

  testWidgets('Test empty name error message', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Tap the button without entering text
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    // Verify the error message appears
    expect(find.text('Por favor ingresa tu nombre'), findsOneWidget);
  });
}
