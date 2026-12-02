import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Calculator multiplies 100 x 100 and formats 10,000', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('1'));
    await tester.tap(find.text('0').last);
    await tester.tap(find.text('0').last);
    await tester.tap(find.text('×'));
    await tester.tap(find.text('1'));
    await tester.tap(find.text('0').last);
    await tester.tap(find.text('0').last);
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('10,000'), findsOneWidget);
    expect(find.text('100 × 100'), findsOneWidget);
  });

  testWidgets('Calculator handles division by zero and clears on backspace', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('8'));
    await tester.tap(find.text('÷'));
    await tester.tap(find.text('0').last);
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('Error'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.backspace_rounded));
    await tester.pump();

    expect(find.text('Error'), findsNothing);
  });
}
