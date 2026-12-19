import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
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
  String? _op;
  bool _newEntry = true;

  String _format(double v) {
    if (v.isNaN || v.isInfinite) return 'Error';
    if (v == v.truncateToDouble()) return v.toInt().toString();
    return v.toString();
  }

  void _digit(String d) {
    setState(() {
      if (_newEntry) {
        _display = d;
        _newEntry = false;
      } else {
        _display = _display == '0' ? d : _display + d;
      }
    });
  }

  void _dot() {
    setState(() {
      if (_newEntry) {
        _display = '0.';
        _newEntry = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _calculate() {
    final second = double.tryParse(_display);
    if (_first == null || _op == null || second == null) return;
    double result;
    switch (_op) {
      case '+':
        result = _first! + second;
        break;
      case '-':
        result = _first! - second;
        break;
      case '×':
        result = _first! * second;
        break;
      default:
        result = second == 0 ? double.nan : _first! / second;
    }
    _display = _format(result);
    _first = null;
    _op = null;
    _newEntry = true;
  }

  void _operator(String op) {
    setState(() {
      if (_first != null && _op != null && !_newEntry) _calculate();
      final value = double.tryParse(_display);
      if (value == null) return;
      _first = value;
      _op = op;
      _newEntry = true;
    });
  }

  void _equals() => setState(_calculate);

  void _clear() {
    setState(() {
      _display = '0';
      _first = null;
      _op = null;
      _newEntry = true;
    });
  }

  void _toggleSign() {
    setState(() {
      if (_display == '0' || _display == 'Error') return;
      _display = _display.startsWith('-') ? _display.substring(1) : '-$_display';
    });
  }

  void _percent() {
    setState(() {
      final v = double.tryParse(_display);
      if (v == null) return;
      _display = _format(v / 100);
      _newEntry = true;
    });
  }

  Widget _button(String label, VoidCallback onTap, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 70,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: onTap,
            child: Text(label, style: const TextStyle(fontSize: 26)),
          ),
        ),
      ),
    );
  }

  Widget _row(List<Widget> children) => Row(children: children);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final opColor = scheme.primary;
    final utilColor = scheme.secondary;
    final numColor = scheme.surfaceContainerHighest;

    Widget num(String d) => _button(d, () => _digit(d), color: numColor);
    Widget op(String o) => _button(o, () => _operator(o), color: opColor);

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
                  child: Text(_display, style: const TextStyle(fontSize: 72)),
                ),
              ),
            ),
            _row([
              _button('C', _clear, color: utilColor),
              _button('±', _toggleSign, color: utilColor),
              _button('%', _percent, color: utilColor),
              op('÷'),
            ]),
            _row([num('7'), num('8'), num('9'), op('×')]),
            _row([num('4'), num('5'), num('6'), op('-')]),
            _row([num('1'), num('2'), num('3'), op('+')]),
            _row([
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: SizedBox(
                    height: 70,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: numColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () => _digit('0'),
                      child: const Text('0', style: TextStyle(fontSize: 26)),
                    ),
                  ),
                ),
              ),
              _button('.', _dot, color: numColor),
              _button('=', _equals, color: opColor),
            ]),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}