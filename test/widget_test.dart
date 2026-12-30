import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:api_auth_test/main.dart';

void main() {
  testWidgets('login screen accepts empty input without validation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));

    await tester.tap(find.text('Log in'));
    await tester.pump();

    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.text('Please enter'), findsNothing);
  });
}
