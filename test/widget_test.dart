// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calculator_app/main.dart';

void main() {
  testWidgets('Calculator starts with zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    final display = tester.widget<Text>(
      find.byKey(const Key('calculator-display')),
    );

    expect(display.data, '0');
  });

  testWidgets('Calculator accepts numeric input', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('7'));
    await tester.pump();

    await tester.tap(find.text('2'));
    await tester.pump();

    final display = tester.widget<Text>(
      find.byKey(const Key('calculator-display')),
    );

    expect(display.data, '72');
  });

  testWidgets('Decimal input prevents duplicate decimal points', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    final decimalButton = find.widgetWithText(FilledButton, '.');

    await tester.ensureVisible(decimalButton);
    await tester.tap(decimalButton);
    await tester.pump();

    await tester.tap(decimalButton);
    await tester.pump();

    final display = tester.widget<Text>(
      find.byKey(const Key('calculator-display')),
    );

    expect(display.data, '0.');
  });

  testWidgets('AC resets the display to zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.widgetWithText(FilledButton, '7'));
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, '2'));
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, 'AC'));
    await tester.pump();

    final display = tester.widget<Text>(
      find.byKey(const Key('calculator-display')),
    );

    expect(display.data, '0');
  });

  testWidgets('Delete removes digits and stops at zero', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.widgetWithText(FilledButton, '7'));
    await tester.pump();

    await tester.tap(find.widgetWithText(FilledButton, '2'));
    await tester.pump();

    final deleteButton = find.widgetWithText(FilledButton, '<');

    final displayFinder = find.byKey(const Key('calculator-display'));

    await tester.tap(deleteButton);
    await tester.pump();

    expect(tester.widget<Text>(displayFinder).data, '7');

    await tester.tap(deleteButton);
    await tester.pump();

    expect(tester.widget<Text>(displayFinder).data, '0');

    await tester.tap(deleteButton);
    await tester.pump();

    expect(tester.widget<Text>(displayFinder).data, '0');
  });
}
