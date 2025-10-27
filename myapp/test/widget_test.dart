import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:myapp/main.dart';

void main() {
  testWidgets('Login screen visible with two input fields', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // App bar title
    expect(find.text('Login'), findsOneWidget);

    // Two text fields: email and password
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Login button present
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });
}
