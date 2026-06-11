import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:test_app/main.dart';

void main() {
  testWidgets('OMKI app loads successfully',
      (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const OMKIApp());

    // Verify that MaterialApp is present
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}