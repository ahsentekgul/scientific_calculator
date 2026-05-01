import 'package:flutter/material.dart';

import '../logic/calculator_engine.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorEngine _calculatorEngine = CalculatorEngine();

  String _displayText = '';

  // UI colors
  static const Color _backgroundColor = Color(0xFF0B1020);
  static const Color _panelColor = Color(0xFF151B2E);
  static const Color _displayColor = Color(0xFF0F172A);
  static const Color _borderColor = Color(0xFF334155);
  static const Color _primaryTextColor = Color(0xFFF8FAFC);
  static const Color _secondaryTextColor = Color(0xFFC4B5FD);

  static const Color _scientificButtonColor = Color(0xFF8B5CF6);
  static const Color _numberButtonColor = Color(0xFF3B314F);
  static const Color _operatorButtonColor = Color(0xFFFF6B6B);
  static const Color _actionButtonColor = Color(0xFFEC407A);
  static const Color _equalsButtonColor = Color(0xFF22C55E);

  // UI sizing
  static const double _maxContentWidth = 760;
  static const double _pagePadding = 12;
  static const double _panelPadding = 16;
  static const double _panelRadius = 22;
  static const double _displayHeight = 108;
  static const double _displayRadius = 16;
  static const double _buttonHeight = 50;
  static const double _buttonRadius = 14;
  static const double _rowSpacing = 10;
  static const double _columnPadding = 5;

  // Static text
  static const String _titleText = 'Scientific Calculator';
  static const String _subtitleText = 'Flutter & Dart';
  static const String _displayLabelText = 'Expression';
  static const String _errorText = 'Error';

  // Button rows
  static const List<List<String>> _buttonRows = [
    ['sin', 'cos', 'tan', 'log'],
    ['sqrt', '^', '(', ')'],
    ['7', '8', '9', '÷'],
    ['4', '5', '6', '×'],
    ['1', '2', '3', '-'],
    ['0', '.', '⌫', '+'],
  ];

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _displayText = '';
        return;
      }

      if (buttonText == '⌫') {
        if (_displayText.isNotEmpty) {
          _displayText = _displayText.substring(0, _displayText.length - 1);
        }
        return;
      }

      if (buttonText == '=') {
        _displayText = _calculatorEngine.calculate(_displayText);
        return;
      }

      if (_displayText == _errorText) {
        _displayText = '';
      }

      if (_isScientificFunction(buttonText)) {
        _displayText += '$buttonText(';
      } else {
        _displayText += buttonText;
      }
    });
  }

  bool _isScientificFunction(String buttonText) {
    return buttonText == 'sin' ||
        buttonText == 'cos' ||
        buttonText == 'tan' ||
        buttonText == 'log' ||
        buttonText == 'sqrt';
  }

  Color _getButtonColor(String buttonText) {
    if (buttonText == 'C' || buttonText == '⌫') {
      return _actionButtonColor;
    }

    if (buttonText == '=') {
      return _equalsButtonColor;
    }

    if (_isScientificFunction(buttonText)) {
      return _scientificButtonColor;
    }

    if (_isOperator(buttonText)) {
      return _operatorButtonColor;
    }

    return _numberButtonColor;
  }

  bool _isOperator(String buttonText) {
    return buttonText == '+' ||
        buttonText == '-' ||
        buttonText == '×' ||
        buttonText == '÷' ||
        buttonText == '^' ||
        buttonText == '(' ||
        buttonText == ')';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(_pagePadding),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                    child: Container(
                      padding: const EdgeInsets.all(_panelPadding),
                      decoration: BoxDecoration(
                        color: _panelColor,
                        borderRadius: BorderRadius.circular(_panelRadius),
                        border: Border.all(color: _borderColor),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              _titleText,
                              style: const TextStyle(
                                color: _primaryTextColor,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              _subtitleText,
                              style: const TextStyle(
                                color: _secondaryTextColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildDisplay(),
                          const SizedBox(height: 12),
                          _buildButtonGrid(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDisplay() {
    return Container(
      width: double.infinity,
      height: _displayHeight,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _displayColor,
        borderRadius: BorderRadius.circular(_displayRadius),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _displayLabelText,
              style: TextStyle(
                color: _secondaryTextColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              _displayText.isEmpty ? '0' : _displayText,
              style: const TextStyle(
                color: _primaryTextColor,
                fontSize: 34,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonGrid() {
    return Column(
      children: [
        for (var i = 0; i < _buttonRows.length; i++) ...[
          _buildButtonRow(_buttonRows[i]),
          if (i < _buttonRows.length - 1) SizedBox(height: _rowSpacing),
        ],
        const SizedBox(height: _rowSpacing),
        Row(
          children: [
            Expanded(
              child: _buildButton('C'),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildButton('='),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildButtonRow(List<String> labels) {
    return Row(
      children: labels
          .map(
            (label) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: _columnPadding),
                child: _buildButton(label),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildButton(String buttonText) {
    return SizedBox(
      height: _buttonHeight,
      child: ElevatedButton(
        onPressed: () => _onButtonPressed(buttonText),
        style: ElevatedButton.styleFrom(
          backgroundColor: _getButtonColor(buttonText),
          foregroundColor: _primaryTextColor,
          elevation: 1,
          shadowColor: const Color(0x55000000),
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_buttonRadius),
            side: BorderSide(color: _borderColor.withValues(alpha: 0.4), width: 0.5),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        child: Text(buttonText),
      ),
    );
  }
}