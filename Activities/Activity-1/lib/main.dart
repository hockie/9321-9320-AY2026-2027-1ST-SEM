import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  double? firstNumber;
  String? operator;
  bool startNewNumber = false;

  // Button layout, row by row
  static const rows = [
    ['C', '⌫', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['0', '.', '='],
  ];

  void onPressed(String key) {
    setState(() {
      if (key == 'C') {
        clear();
      } else if (key == '⌫') {
        backspace();
      } else if ('+-×÷'.contains(key)) {
        chooseOperator(key);
      } else if (key == '=') {
        equals();
      } else {
        addInput(key);
      }
    });
  }

  void clear() {
    display = '0';
    firstNumber = null;
    operator = null;
    startNewNumber = false;
  }

  void backspace() {
    if (startNewNumber || display == 'Error') return;
    display = display.substring(0, display.length - 1);
    if (display.isEmpty || display == '-') display = '0';
  }

  void addInput(String key) {
    if (startNewNumber || display == 'Error') {
      display = '0';
      startNewNumber = false;
    }
    if (key == '.') {
      if (!display.contains('.')) display += '.';
    } else if (display == '0') {
      display = key;
    } else if (display.length < 15) {
      display += key;
    }
  }

  void chooseOperator(String key) {
    if (display == 'Error') return;
    // Allows chaining, e.g. 2 + 3 + 4
    if (operator != null && !startNewNumber) calculate();
    if (display == 'Error') return;
    firstNumber = double.parse(display);
    operator = key;
    startNewNumber = true;
  }

  void equals() {
    if (operator == null || startNewNumber) return;
    calculate();
    operator = null;
    startNewNumber = true;
  }

  void calculate() {
    final a = firstNumber!;
    final b = double.parse(display);
    final double result;

    switch (operator) {
      case '+':
        result = a + b;
      case '-':
        result = a - b;
      case '×':
        result = a * b;
      default:
        result = a / b;
    }

    if (!result.isFinite) {
      clear();
      display = 'Error'; // e.g. division by zero
      return;
    }
    display = format(result);
  }

  String format(double value) {
    // Rounding hides results like 0.30000000000000004
    var text = double.parse(value.toStringAsPrecision(12)).toString();
    if (text.endsWith('.0')) text = text.substring(0, text.length - 2);
    return text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(display, style: const TextStyle(fontSize: 64)),
                ),
              ),
            ),
            for (final row in rows)
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final key in row)
                      Expanded(
                        // C and 0 are double width
                        flex: key == 'C' || key == '0' ? 2 : 1,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: FilledButton.tonal(
                            onPressed: () => onPressed(key),
                            child: Text(
                              key,
                              style: const TextStyle(fontSize: 28),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}