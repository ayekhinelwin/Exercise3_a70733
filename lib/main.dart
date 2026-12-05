import 'package:material_ui/material_ui.dart';

import 'dart:math' as math;

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3979DD),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF101620),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  double? _storedValue;
  String? _operator;
  bool _startNewInput = false;
  double? _memory;

  static const List<String> _buttons = [
    'AC',
    '<',
    '%',
    '/',
    '7',
    '8',
    '9',
    'x',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '±',
    '0',
    '.',
    '=',
  ];

  static const List<String> _scientificButtons = ['√', 'x²', 'xʸ'];

  static const List<String> _memoryButtons = ['MS', 'MR', 'MC'];

  // Check whether a button is a number.
  bool _isDigit(String value) {
    return RegExp(r'^[0-9]$').hasMatch(value);
  }

  // Enter a number into the calculator display.
  void _enterDigit(String digit) {
    setState(() {
      if (_display.startsWith('Error')) {
        _display = '0';
        _storedValue = null;
        _operator = null;
        _startNewInput = true;
      }

      if (_startNewInput || _display == '0') {
        _display = digit;
        _startNewInput = false;
      } else {
        _display += digit;
      }
    });
  }

  // Enter a decimal point and prevent duplicates.
  void _enterDecimal() {
    setState(() {
      if (_display.startsWith('Error')) {
        _display = '0';
        _storedValue = null;
        _operator = null;
        _startNewInput = true;
      }

      if (_startNewInput) {
        _display = '0';
        _startNewInput = false;
      }

      if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  // Reset the calculator display.
  void _clear() {
    setState(() {
      _display = '0';
      _storedValue = null;
      _operator = null;
      _startNewInput = false;
    });
  }

  //Display the percentage of the current value.
  void _percentage() {
    if (_startNewInput && _operator != null) {
      return;
    }

    final value = double.tryParse(_display);

    if (value == null) {
      return;
    }

    setState(() {
      _display = _formatNumber(value / 100);
      _startNewInput = _operator == null;
    });
  }

  // Toggle between positive and negative values.
  void _toggleSign() {
    if (_startNewInput && _operator != null) {
      return;
    }

    final value = double.tryParse(_display);

    if (value == null || value == 0) {
      return;
    }

    setState(() {
      if (_display.startsWith('-')) {
        _display = _display.substring(1);
      } else {
        _display = '-$_display';
      }
    });
  }

  // Apply a mathematical function to the current number.
  void _applyUnary(
    double Function(double) operation, {
    String errorMessage = 'Error: Invalid result',
  }) {
    if (_startNewInput && _operator != null) {
      return;
    }

    final value = double.tryParse(_display);

    if (value == null) {
      return;
    }

    setState(() {
      final result = operation(value);

      if (!result.isFinite) {
        _showError(errorMessage);
        return;
      }

      _display = _formatNumber(result);
      _startNewInput = _operator == null;
    });
  }

  // Calculate the square root.
  void _squareRoot() {
    _applyUnary(
      (value) => math.sqrt(value),
      errorMessage: 'Error: Negative square root',
    );
  }

  // Calculate the square of a number.
  void _square() {
    _applyUnary((value) => value * value);
  }

  // Save the displayed number into memory.
  void _memoryStore() {
    final value = double.tryParse(_display);

    if (value == null || !value.isFinite) {
      return;
    }

    setState(() {
      _memory = value;
    });
  }

  // Retrieve the stored memory value.
  void _memoryRecall() {
    final value = _memory;

    if (value == null) {
      return;
    }

    setState(() {
      _display = _formatNumber(value);
      _startNewInput = _operator == null;
    });
  }

  // Remove the stored memory value.
  void _memoryClear() {
    setState(() {
      _memory = null;
    });
  }

  // Determine the action for each button.
  VoidCallback? _buttonAction(String label) {
    if (_isDigit(label)) {
      return () => _enterDigit(label);
    }

    if (label == '.') {
      return _enterDecimal;
    }

    if (label == 'AC') {
      return _clear;
    }

    if (label == '<') {
      return _delete;
    }

    if (['+', '-', 'x', '/', 'xʸ'].contains(label)) {
      return () => _selectOperator(label);
    }

    if (label == '=') {
      return _equals;
    }

    if (label == '%') {
      return _percentage;
    }

    if (label == '±') {
      return _toggleSign;
    }

    if (label == '√') {
      return _squareRoot;
    }

    if (label == 'x²') {
      return _square;
    }

    if (label == 'MS') {
      return _memoryStore;
    }

    if (label == 'MR') {
      return _memoryRecall;
    }

    if (label == 'MC') {
      return _memoryClear;
    }

    return null;
  }

  // Delete the last character from the display.
  void _delete() {
    if (_display.startsWith('Error')) {
      _clear();
      return;
    }

    if (_startNewInput && _operator != null) {
      return;
    }

    setState(() {
      if (_display.length <= 1) {
        _display = '0';
      } else {
        _display = _display.substring(0, _display.length - 1);
      }

      if (_display == '-') {
        _display = '0';
      }

      _startNewInput = false;
    });
  }

  // Format calculation results.
  String _formatNumber(double value) {
    if (value == 0) {
      return '0';
    }

    final formatted = double.parse(value.toStringAsPrecision(12)).toString();

    if (formatted.endsWith('.0')) {
      return formatted.substring(0, formatted.length - 2);
    }

    return formatted;
  }

  // Display an error and reset calculation state.
  void _showError(String message) {
    _display = message;
    _storedValue = null;
    _operator = null;
    _startNewInput = true;
  }

  // Perform the selected mathematical operation.
  double _calculate(double left, double right, String operator) {
    switch (operator) {
      case '+':
        return left + right;

      case '-':
        return left - right;

      case 'x':
        return left * right;

      case '/':
        return left / right;

      case 'xʸ':
        return math.pow(left, right).toDouble();

      default:
        throw StateError('Unsupported operator');
    }
  }

  // Evaluate the current calculation.
  bool _evaluate() {
    final left = _storedValue;
    final right = double.tryParse(_display);
    final operation = _operator;

    if (left == null || right == null || operation == null) {
      return false;
    }

    if (operation == '/' && right == 0) {
      _showError('Error: Division by zero');
      return false;
    }

    final result = _calculate(left, right, operation);

    if (!result.isFinite) {
      _showError('Error: Invalid result');
      return false;
    }

    _display = _formatNumber(result);
    return true;
  }

  // Store the selected operator.
  void _selectOperator(String operator) {
    setState(() {
      if (_operator != null && !_startNewInput) {
        if (!_evaluate()) {
          return;
        }
      }

      final current = double.tryParse(_display);

      if (current == null) {
        return;
      }

      _storedValue = current;
      _operator = operator;
      _startNewInput = true;
    });
  }

  // Complete the calculation.
  void _equals() {
    if (_operator == null || _startNewInput) {
      return;
    }

    setState(() {
      if (!_evaluate()) {
        return;
      }

      _storedValue = null;
      _operator = null;
      _startNewInput = true;
    });
  }

  // Build an individual calculator button.
  Widget _buildButton(String label) {
    final bool isOperator = ['/', 'x', '-', '+', 'xʸ'].contains(label);

    Color background = const Color(0xFF242F40);
    Color foreground = Colors.white;

    if (isOperator) {
      background = const Color(0xFF25416A);
    }

    if (label == 'AC') {
      background = const Color(0xFF4B2637);
      foreground = const Color(0xFFFDA4AF);
    }

    if (label == '=') {
      background = const Color(0xFF3979DD);
    }

    if (_scientificButtons.contains(label)) {
      background = const Color(0xFF25483F);
      foreground = const Color(0xFFB1F2D9);
    }

    if (_memoryButtons.contains(label)) {
      background = const Color(0xFF302A49);
      foreground = const Color(0xFFD9CBFF);
    }

    if (_operator == label) {
      background = const Color(0xFF5489E8);
      foreground = Colors.white;
    }

    return FilledButton(
      onPressed: _buttonAction(label),
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: background,
        disabledForegroundColor: foreground.withAlpha(150),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildKeypad(List<String> buttons, int columns, double buttonHeight) {
    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      mainAxisExtent: buttonHeight,
      children: buttons.map(_buildButton).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Calculator',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _memory == null ? 'STANDARD MODE' : 'STANDARD MODE • M',
                    key: const Key('memory-status'),
                    style: const TextStyle(
                      fontSize: 12,
                      letterSpacing: 2,
                      color: Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Calculator display.
                  Container(
                    height: 125,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C2635),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _display.startsWith('Error')
                              ? 'INVALID OPERATION'
                              : _operator != null && _storedValue != null
                              ? '${_formatNumber(_storedValue!)} $_operator'
                              : 'RESULT',
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Text(
                              _display,
                              key: const Key('calculator-display'),
                              style: TextStyle(
                                fontSize: _display.startsWith('Error')
                                    ? 24
                                    : 46,
                                fontWeight: FontWeight.w500,
                                color: _display.startsWith('Error')
                                    ? const Color(0xFFFDA4AF)
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Responsive calculator keypad.
                  // Standard calculator keypad.
                  _buildKeypad(_buttons, 4, 52),

                  const SizedBox(height: 16),

                  const Text(
                    'SCIENTIFIC FUNCTIONS',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      color: Colors.blueGrey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  _buildKeypad(_scientificButtons, 3, 44),

                  const SizedBox(height: 16),

                  const Text(
                    'MEMORY',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.5,
                      color: Colors.blueGrey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  _buildKeypad(_memoryButtons, 3, 44),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
