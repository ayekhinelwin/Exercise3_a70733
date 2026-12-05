import 'package:material_ui/material_ui.dart';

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

  // Check whether a button is a number.
  bool _isDigit(String value) {
    return RegExp(r'^[0-9]$').hasMatch(value);
  }

  // Enter a number into the calculator display.
  void _enterDigit(String digit) {
    setState(() {
      if (_display == '0') {
        _display = digit;
      } else {
        _display += digit;
      }
    });
  }

  // Enter a decimal point and prevent duplicates.
  void _enterDecimal() {
    setState(() {
      if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  // Reset the calculator display.
  void _clear() {
    setState(() {
      _display = '0';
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

    return null;
  }

  // Delete the last character from the display.
  void _delete() {
    setState(() {
      if (_display.length <= 1) {
        _display = '0';
      } else {
        _display = _display.substring(0, _display.length - 1);
      }
    });
  }

  // Build an individual calculator button.
  Widget _buildButton(String label) {
    final bool isOperator = ['/', 'x', '-', '+'].contains(label);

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
                  const Text(
                    'STANDARD MODE',
                    style: TextStyle(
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
                        const Text(
                          'RESULT',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            letterSpacing: 2,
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
                              style: const TextStyle(
                                fontSize: 46,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Responsive calculator keypad.
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.35,
                    children: _buttons.map(_buildButton).toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
