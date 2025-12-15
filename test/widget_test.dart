import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weathermap/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp()); // ✅ removed const

    // Basic sanity check: MaterialApp exists
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
