import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:taiwantalk/main.dart';

void main() {
  testWidgets('shows prompt when translating empty input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Translate'));
    await tester.pump();

    expect(find.text('Please enter text to translate'), findsOneWidget);
  });

  testWidgets('shows translated text after input', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'hello');
    await tester.tap(find.text('Translate'));
    await tester.pump();

    expect(find.text('Translated: hello'), findsOneWidget);
  });
}
