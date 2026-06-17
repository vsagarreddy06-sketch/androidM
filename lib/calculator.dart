import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _displayText = '0';
  double? _firstOperand;
  String? _pendingOperator;
  bool _nextInputShouldReplace = false;

  void _appendDigit(String digit) {
    setState(() {
      if (digit == '.' && _displayText.contains('.')) return; // prevent multiple dots
      if (_nextInputShouldReplace || _displayText == '0') {
        _displayText = digit == '.' ? '0.' : digit;
        _nextInputShouldReplace = false;
      } else {
        _displayText += digit;
      }
    });
  }

  
  void _pressOperator(String operator) {
    setState(() {
      final current = double.tryParse(_displayText) ?? 0.0;
      if (_firstOperand == null) {
        _firstOperand = current;
      } else if (_pendingOperator != null && !_nextInputShouldReplace) {
        _firstOperand = _calculate(_firstOperand!, current, _pendingOperator!);
        _displayText = _formatNumber(_firstOperand!);
      }
      _pendingOperator = operator;
      _nextInputShouldReplace = true;
    });
  }

  
  void _pressEquals() {
    setState(() {
      final current = double.tryParse(_displayText) ?? 0.0;
      if (_pendingOperator != null && _firstOperand != null) {
        final result = _calculate(_firstOperand!, current, _pendingOperator!);
        _displayText = _formatNumber(result);
        _firstOperand = null;
        _pendingOperator = null;
        _nextInputShouldReplace = true;
      }
    });
  }

  void _pressClear() {
    setState(() {
      _displayText = '0';
      _firstOperand = null;
      _pendingOperator = null;
      _nextInputShouldReplace = false;
    });
  }

  double _calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        return b == 0 ? double.nan : a / b;
      case '%':
        return a % b;
      default:
        return b;
    }
  }

  String _formatNumber(double v) {
    if (v.isNaN) return 'Error';
    if (v == v.roundToDouble()) return v.toStringAsFixed(0);
    return v.toString();
  }

  Widget _buildButton(String label, {Color? color, required VoidCallback onPressed}) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Colors.grey[200],
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        onPressed: onPressed,
        child: Text(label, style: const TextStyle(fontSize: 20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      '7', '8', '9', '/',
      '4', '5', '6', '*',
      '1', '2', '3', '-',
      '0', '.', '%', '+',
    ];

    return Column(
      children: [
        
        Expanded(
          child: Container(
            width: double.infinity,
            color: Colors.black,
            padding: const EdgeInsets.all(24),
            alignment: Alignment.bottomRight,
            child: Text(
              _displayText,
              style: const TextStyle(color: Colors.white, fontSize: 48),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),

        
        GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: buttons.map((b) {
            if (b == '/' || b == '*' || b == '-' || b == '+' || b == '%') {
              return _buildButton(b, color: Colors.orange[300], onPressed: () => _pressOperator(b));
            } else if (b == '.') {
              return _buildButton(b, onPressed: () => _appendDigit('.'));
            } else {
              return _buildButton(b, onPressed: () => _appendDigit(b));
            }
          }).toList(),
        ),

        
        Row(
          children: [
            Expanded(child: _buildButton('C', color: Colors.red[300], onPressed: _pressClear)),
            Expanded(child: _buildButton('=', color: Colors.green[300], onPressed: _pressEquals)),
          ],
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
