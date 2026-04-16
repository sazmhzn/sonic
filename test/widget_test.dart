import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sonic_editorial/main.dart';

void main() {
  testWidgets('App launches', (WidgetTester tester) async {
    await tester.pumpWidget(const SonicEditorialApp());
    expect(find.text('Sonic Editorial'), findsOneWidget);
  });
}
