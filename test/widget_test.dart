import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cdt_app/main.dart';

void main() {
  testWidgets('CDT App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CDTApp());

    // Verify the splash screen appears
    expect(find.text('Connected Digital Twin'), findsOneWidget);
  });
}
