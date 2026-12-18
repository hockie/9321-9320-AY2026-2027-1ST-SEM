import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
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
  double? _first;
  String? _operator;
  bool _newEntry = true;

  void _onDigit(String d) {
    setState(() {
      if (_newEntry || _display == '0') {
        _display = d;
        _newEntry = false;
      } else {
        _display += d;
      }
    });
  }

  void _onDot() {
    setState(() {
      if (_newEntry) {
        _display = '0.';
        _newEntry = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _onOperator(String op) {
    final current = double.tryParse(_display);
    if (current == null) return;
    setState(() {
      if (_operator != null && !_newEntry) {
        _calculate();
        if (_display == 'Error') return;
      }
      _first = double.tryParse(_display);
      _operator = op;
      _newEntry = true;
    });
  }

  void _onEquals() {
    if (_operator == null) return;
    setState(() {
      _calculate();
      _operator = null;
      _newEntry = true;
    });
  }

  void _calculate() {
    final second = double.tryParse(_display);
    if (_first == null || _operator == null || second == null) return;

    double result;
    switch (_operator) {
      case '+':
        result = _first! + second;
        break;
      case '-':
        result = _first! - second;
        break;
      case 'x':
        result = _first! * second;
        break;
      case '/':
        if (second == 0) {
          _display = '0';
          _first = null;
          _operator = null;
          _newEntry = true;
          return;
        }
        result = _first! / second;
        break;
      default:
        return;
    }

    _display = result % 1 == 0 ? result.toInt().toString() : result.toString();
    _first = result;
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _first = null;
      _operator = null;
      _newEntry = true;
    });
  }

  Widget _button(String label, VoidCallback onPressed, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 72,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: onPressed,
            child: Text(label, style: const TextStyle(fontSize: 26)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final opColor = scheme.secondary;
    final numColor = scheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: FittedBox(
                  child: Text(
                    _display,
                    style: const TextStyle(
                        fontSize: 64, fontWeight: FontWeight.w300),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Row(children: [
                    _button('C', _onClear, color: Colors.redAccent),
                    _button('/', () => _onOperator('/'), color: opColor),
                  ]),
                  Row(children: [
                    _button('7', () => _onDigit('7'), color: numColor),
                    _button('8', () => _onDigit('8'), color: numColor),
                    _button('9', () => _onDigit('9'), color: numColor),
                    _button('x', () => _onOperator('x'), color: opColor),
                  ]),
                  Row(children: [
                    _button('4', () => _onDigit('4'), color: numColor),
                    _button('5', () => _onDigit('5'), color: numColor),
                    _button('6', () => _onDigit('6'), color: numColor),
                    _button('-', () => _onOperator('-'), color: opColor),
                  ]),
                  Row(children: [
                    _button('1', () => _onDigit('1'), color: numColor),
                    _button('2', () => _onDigit('2'), color: numColor),
                    _button('3', () => _onDigit('3'), color: numColor),
                    _button('+', () => _onOperator('+'), color: opColor),
                  ]),
                  Row(children: [
                    _button('0', () => _onDigit('0'), color: numColor),
                    _button('.', _onDot, color: numColor),
                    _button('=', _onEquals, color: Colors.green),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}