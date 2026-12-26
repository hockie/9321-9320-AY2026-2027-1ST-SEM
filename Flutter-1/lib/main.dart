import 'package:flutter/material.dart';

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
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.dark,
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
  String _expression = '';
  double? _firstOperand;
  String? _operator;
  bool _startNewNumber = false;

  String _format(double value) {
    if (value == value.truncateToDouble() && value.abs() < 1e15) {
      return value.toInt().toString();
    }
    String s = value.toStringAsFixed(8);
    s = s.replaceFirst(RegExp(r'0+$'), '');
    s = s.replaceFirst(RegExp(r'\.$'), '');
    return s;
  }

  double? _compute(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b == 0 ? null : a / b;
    }
    return b;
  }

  void _onDigit(String digit) {
    setState(() {
      if (_startNewNumber || _display == '0' || _display == 'Error') {
        _display = digit;
        _startNewNumber = false;
      } else {
        _display += digit;
      }
    });
  }

  void _onDecimal() {
    setState(() {
      if (_startNewNumber || _display == 'Error') {
        _display = '0.';
        _startNewNumber = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  void _onOperator(String op) {
    setState(() {
      if (_display == 'Error') return;
      final current = double.parse(_display);
      if (_firstOperand != null && _operator != null && !_startNewNumber) {
        final result = _compute(_firstOperand!, current, _operator!);
        if (result == null) {
          _showError();
          return;
        }
        _firstOperand = result;
        _display = _format(result);
      } else {
        _firstOperand = current;
      }
      _operator = op;
      _expression = '${_format(_firstOperand!)} $op';
      _startNewNumber = true;
    });
  }

  void _onEquals() {
    setState(() {
      if (_firstOperand == null || _operator == null || _display == 'Error') {
        return;
      }
      final second = double.parse(_display);
      final result = _compute(_firstOperand!, second, _operator!);
      if (result == null) {
        _showError();
        return;
      }
      _expression = '${_format(_firstOperand!)} $_operator ${_format(second)} =';
      _display = _format(result);
      _firstOperand = null;
      _operator = null;
      _startNewNumber = true;
    });
  }

  void _showError() {
    _display = 'Error';
    _expression = '';
    _firstOperand = null;
    _operator = null;
    _startNewNumber = true;
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _expression = '';
      _firstOperand = null;
      _operator = null;
      _startNewNumber = false;
    });
  }

  void _onBackspace() {
    setState(() {
      if (_startNewNumber || _display == 'Error') return;
      if (_display.length <= 1 || (_display.length == 2 && _display.startsWith('-'))) {
        _display = '0';
      } else {
        _display = _display.substring(0, _display.length - 1);
      }
    });
  }

  void _onToggleSign() {
    setState(() {
      if (_display == '0' || _display == 'Error') return;
      _display = _display.startsWith('-') ? _display.substring(1) : '-$_display';
    });
  }

  void _onPercent() {
    setState(() {
      if (_display == 'Error') return;
      _display = _format(double.parse(_display) / 100);
    });
  }

  Widget _button(
    String label, {
    required VoidCallback onTap,
    Color? background,
    Color? foreground,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox.expand(
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: background ?? scheme.surfaceContainerHighest,
              foregroundColor: foreground ?? scheme.onSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: onTap,
            child: Text(label, style: const TextStyle(fontSize: 26)),
          ),
        ),
      ),
    );
  }

  Widget _row(List<Widget> children) => Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final opBg = scheme.primary;
    final opFg = scheme.onPrimary;
    final fnBg = scheme.secondaryContainer;
    final fnFg = scheme.onSecondaryContainer;

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Calculator')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: TextStyle(
                        fontSize: 24,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _display,
                        style: const TextStyle(
                          fontSize: 64,
                          fontWeight: FontWeight.w300,
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 16),
              child: Column(
                children: [
                  _row([
                    _button('C', onTap: _onClear, background: fnBg, foreground: fnFg),
                    _button('⌫', onTap: _onBackspace, background: fnBg, foreground: fnFg),
                    _button('%', onTap: _onPercent, background: fnBg, foreground: fnFg),
                    _button('÷', onTap: () => _onOperator('÷'), background: opBg, foreground: opFg),
                  ]),
                  _row([
                    _button('7', onTap: () => _onDigit('7')),
                    _button('8', onTap: () => _onDigit('8')),
                    _button('9', onTap: () => _onDigit('9')),
                    _button('×', onTap: () => _onOperator('×'), background: opBg, foreground: opFg),
                  ]),
                  _row([
                    _button('4', onTap: () => _onDigit('4')),
                    _button('5', onTap: () => _onDigit('5')),
                    _button('6', onTap: () => _onDigit('6')),
                    _button('-', onTap: () => _onOperator('-'), background: opBg, foreground: opFg),
                  ]),
                  _row([
                    _button('1', onTap: () => _onDigit('1')),
                    _button('2', onTap: () => _onDigit('2')),
                    _button('3', onTap: () => _onDigit('3')),
                    _button('+', onTap: () => _onOperator('+'), background: opBg, foreground: opFg),
                  ]),
                  _row([
                    _button('±', onTap: _onToggleSign),
                    _button('0', onTap: () => _onDigit('0')),
                    _button('.', onTap: _onDecimal),
                    _button('=', onTap: _onEquals, background: opBg, foreground: opFg),
                  ]),
                ],
              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
