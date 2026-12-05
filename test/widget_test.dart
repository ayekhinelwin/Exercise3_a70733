// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:calculator_app/main.dart';

Future<void> pressButtons(WidgetTester tester, List<String> buttons) async {
  for (final label in buttons) {
    final button = find.widgetWithText(FilledButton, label);

    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();
  }
}

String? getDisplay(WidgetTester tester) {
  return tester.widget<Text>(find.byKey(const Key('calculator-display'))).data;
}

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

  testWidgets('Addition calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['7', '+', '5', '=']);

    expect(getDisplay(tester), '12');
  });

  testWidgets('Subtraction supports negative results', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['5', '-', '8', '=']);

    expect(getDisplay(tester), '-3');
  });

  testWidgets('Multiplication calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['7', 'x', '8', '=']);

    expect(getDisplay(tester), '56');
  });

  testWidgets('Division calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['8', '/', '2', '=']);

    expect(getDisplay(tester), '4');
  });

  testWidgets('Division by zero displays an error', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['8', '/', '0', '=']);

    expect(getDisplay(tester), 'Error: Division by zero');
  });

  testWidgets('Calculator recovers after division error', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['8', '/', '0', '=', '5']);

    expect(getDisplay(tester), '5');
  });

  testWidgets('Percentage converts a number correctly', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['5', '0', '%']);

    expect(getDisplay(tester), '0.5');
  });

  testWidgets('Sign toggle changes positive and negative values', (
    tester,
  ) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['8', '±']);
    expect(getDisplay(tester), '-8');

    await pressButtons(tester, ['±']);
    expect(getDisplay(tester), '8');
  });

  testWidgets('Square root calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['8', '1', '√']);

    expect(getDisplay(tester), '9');
  });

  testWidgets('Square root rejects negative numbers', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['9', '±', '√']);

    expect(getDisplay(tester), 'Error: Negative square root');
  });

  testWidgets('Square calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['6', 'x²']);

    expect(getDisplay(tester), '36');
  });

  testWidgets('Power calculates the correct result', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['2', 'xʸ', '5', '=']);

    expect(getDisplay(tester), '32');
  });

  testWidgets('Memory store activates the memory indicator', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['4', '2', 'MS']);

    expect(find.text('STANDARD MODE • M'), findsOneWidget);
  });

  testWidgets('Memory recall retrieves a stored number', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['4', '2', 'MS', 'AC', 'MR']);

    expect(getDisplay(tester), '42');
  });

  testWidgets('Memory clear removes the stored value', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['7', 'MS', 'MC', 'AC', 'MR']);

    expect(getDisplay(tester), '0');
    expect(find.text('STANDARD MODE • M'), findsNothing);
  });

  testWidgets('Calculator recovers after square root error', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['9', '±', '√']);

    expect(getDisplay(tester), 'Error: Negative square root');

    await pressButtons(tester, ['5']);

    expect(getDisplay(tester), '5');
  });

  testWidgets('Decimal input recovers after square root error', (tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await pressButtons(tester, ['9', '±', '√', '.', '5']);

    expect(getDisplay(tester), '0.5');
  });
}
