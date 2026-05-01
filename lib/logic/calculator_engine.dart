import 'dart:math';

class CalculatorEngine {
  String calculate(String input) {
    try {
      final expression = input.replaceAll(' ', '');

      if (expression.isEmpty) {
        return 'Error';
      }

      if (expression.startsWith('sin(') && expression.endsWith(')')) {
        return _calculateFunction(expression, 'sin');
      }

      if (expression.startsWith('cos(') && expression.endsWith(')')) {
        return _calculateFunction(expression, 'cos');
      }

      if (expression.startsWith('tan(') && expression.endsWith(')')) {
        return _calculateFunction(expression, 'tan');
      }

      if (expression.startsWith('log(') && expression.endsWith(')')) {
        return _calculateFunction(expression, 'log');
      }

      if (expression.startsWith('sqrt(') && expression.endsWith(')')) {
        return _calculateFunction(expression, 'sqrt');
      }

      return _calculateBasicOperation(expression);
    } catch (_) {
      return 'Error';
    }
  }

  String _calculateFunction(String expression, String functionName) {
    final startIndex = functionName.length + 1;
    final endIndex = expression.length - 1;

    final valueText = expression.substring(startIndex, endIndex);
    final value = double.tryParse(valueText);

    if (value == null) {
      return 'Error';
    }

    double result;

    switch (functionName) {
      case 'sin':
        result = sin(_degreesToRadians(value));
        break;
      case 'cos':
        result = cos(_degreesToRadians(value));
        break;
      case 'tan':
        result = tan(_degreesToRadians(value));
        break;
      case 'log':
        if (value <= 0) {
          return 'Error';
        }
        result = log(value) / ln10;
        break;
      case 'sqrt':
        if (value < 0) {
          return 'Error';
        }
        result = sqrt(value);
        break;
      default:
        return 'Error';
    }

    return _formatResult(result);
  }

  String _calculateBasicOperation(String expression) {
    final operators = ['+', '-', '×', '÷', '^'];

    for (final operator in operators) {
      final operatorIndex = expression.indexOf(operator);

      if (operatorIndex > 0 && operatorIndex == expression.lastIndexOf(operator)) {
        final leftText = expression.substring(0, operatorIndex);
        final rightText = expression.substring(operatorIndex + 1);

        final leftValue = double.tryParse(leftText);
        final rightValue = double.tryParse(rightText);

        if (leftValue == null || rightValue == null) {
          return 'Error';
        }

        double result;

        switch (operator) {
          case '+':
            result = leftValue + rightValue;
            break;
          case '-':
            result = leftValue - rightValue;
            break;
          case '×':
            result = leftValue * rightValue;
            break;
          case '÷':
            if (rightValue == 0) {
              return 'Error';
            }
            result = leftValue / rightValue;
            break;
          case '^':
            result = pow(leftValue, rightValue).toDouble();
            break;
          default:
            return 'Error';
        }

        return _formatResult(result);
      }
    }

    return 'Error';
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  String _formatResult(double result) {
    if (result.isNaN || result.isInfinite) {
      return 'Error';
    }

    if (result.abs() < 0.000000001) {
      result = 0;
    }

    if (result == result.roundToDouble()) {
      return result.toInt().toString();
    }

    return result
        .toStringAsFixed(6)
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}