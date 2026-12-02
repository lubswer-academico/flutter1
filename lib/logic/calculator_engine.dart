import 'dart:math' as math;

/// Pure calculation engine supporting expressions, parentheses, sqrt, and square.
class CalculatorEngine {
  String _expression = '';
  String _display = '0';
  bool _hasResult = false;
  bool _hasError = false;

  String get expression => _expression;
  String get display => _hasError ? 'Error' : _formatDisplay(_display);
  bool get hasResult => _hasResult && !_hasError;

  static const Set<String> _operators = {'+', '-', '×', '÷'};

  void inputDigit(String digit) {
    if (_hasError || _hasResult) {
      _expression = '';
      _display = digit;
      _hasResult = false;
      _hasError = false;
      return;
    }

    if (_display == '0') {
      _display = digit;
    } else if (_endsWithOperator(_display) || _display.endsWith('(')) {
      _display += digit;
    } else if (_currentNumberToken(_display) == '0') {
      _display = _display.substring(0, _display.length - 1) + digit;
    } else {
      _display += digit;
    }
  }

  void inputDecimal() {
    if (_hasError || _hasResult) {
      _expression = '';
      _display = '0.';
      _hasResult = false;
      _hasError = false;
      return;
    }

    final token = _currentNumberToken(_display);
    if (token.contains('.')) return;

    if (_endsWithOperator(_display) || _display.endsWith('(')) {
      _display += '0.';
    } else {
      _display += '.';
    }
  }

  void inputOperator(String op) {
    if (_hasError) return;

    if (_hasResult) {
      _expression = '';
      _hasResult = false;
    }

    if (_display.isEmpty || _display.endsWith('(')) {
      if (op == '-') {
        _display += '-';
      }
      return;
    }

    if (_endsWithOperator(_display)) {
      _display = _display.substring(0, _display.length - 1) + op;
    } else {
      _display += op;
    }
  }

  void inputParenthesis(String paren) {
    if (_hasError || _hasResult) {
      _expression = '';
      _display = paren == '(' ? '(' : '0';
      _hasResult = false;
      _hasError = false;
      return;
    }

    if (paren == '(') {
      if (_display == '0') {
        _display = '(';
      } else if (_endsWithOperator(_display) || _display.endsWith('(')) {
        _display += '(';
      } else {
        _display += '×(';
      }
    } else {
      final openCount = '('.allMatches(_display).length;
      final closeCount = ')'.allMatches(_display).length;
      if (openCount > closeCount &&
          !_endsWithOperator(_display) &&
          !_display.endsWith('(')) {
        _display += ')';
      }
    }
  }

  void applySquareRoot() {
    _applyUnary((value) {
      if (value < 0) return null;
      return math.sqrt(value);
    });
  }

  void applySquare() {
    _applyUnary((value) => value * value);
  }

  void applyPercent() {
    _applyUnary((value) => value / 100);
  }

  void _applyUnary(double? Function(double) fn) {
    if (_hasError) return;

    final value = _evaluateExpression(_display);
    if (value == null) {
      _setError();
      return;
    }

    final result = fn(value);
    if (result == null || result.isNaN || result.isInfinite) {
      _setError();
      return;
    }

    _expression = '';
    _display = _formatRawNumber(result);
    _hasResult = true;
  }

  void evaluate() {
    if (_hasError) return;

    var expr = _display;
    final openCount = '('.allMatches(expr).length;
    final closeCount = ')'.allMatches(expr).length;
    if (openCount > closeCount) {
      expr += ')' * (openCount - closeCount);
    }

    final result = _evaluateExpression(expr);
    if (result == null || result.isNaN || result.isInfinite) {
      _setError();
      return;
    }

    _expression = _formatExpression(expr);
    _display = _formatRawNumber(result);
    _hasResult = true;
  }

  void backspace() {
    if (_hasError || _hasResult) {
      clear();
      return;
    }

    if (_display.length <= 1) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
  }

  void clear() {
    _expression = '';
    _display = '0';
    _hasResult = false;
    _hasError = false;
  }

  void _setError() {
    _expression = '';
    _display = 'Error';
    _hasResult = false;
    _hasError = true;
  }

  bool _endsWithOperator(String text) {
    if (text.isEmpty) return false;
    return _operators.contains(text[text.length - 1]);
  }

  String _currentNumberToken(String text) {
    var i = text.length - 1;
    while (i >= 0 && !_operators.contains(text[i]) && text[i] != '(' && text[i] != ')') {
      i--;
    }
    return text.substring(i + 1);
  }

  String _formatExpression(String expr) {
    return expr
        .replaceAll('+', ' + ')
        .replaceAll('-', ' - ')
        .replaceAll('×', ' × ')
        .replaceAll('÷', ' ÷ ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  String _formatRawNumber(double value) {
    if (value == -0) return '0';
    final rounded = double.parse(value.toStringAsPrecision(12));
    if (rounded == rounded.truncateToDouble()) {
      return rounded.toInt().toString();
    }
    return rounded.toString();
  }

  String _formatDisplay(String raw) {
    return raw.replaceAllMapped(RegExp(r'\d+(\.\d+)?'), (match) {
      final token = match.group(0)!;
      final parts = token.split('.');
      final intPart = parts[0].replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
      return parts.length > 1 ? '$intPart.${parts[1]}' : intPart;
    });
  }

  double? _evaluateExpression(String expr) {
    try {
      final parser = _ExpressionParser(expr);
      final value = parser.parseExpression();
      if (!parser.isAtEnd) return null;
      return value;
    } catch (_) {
      return null;
    }
  }
}

class _ExpressionParser {
  _ExpressionParser(this.input);

  final String input;
  int _pos = 0;

  bool get isAtEnd => _pos >= input.length;

  double parseExpression() {
    var left = _parseTerm();
    while (!isAtEnd) {
      final op = input[_pos];
      if (op == '+' || op == '-') {
        _pos++;
        final right = _parseTerm();
        left = op == '+' ? left + right : left - right;
      } else {
        break;
      }
    }
    return left;
  }

  double _parseTerm() {
    var left = _parseFactor();
    while (!isAtEnd) {
      final op = input[_pos];
      if (op == '×' || op == '÷') {
        _pos++;
        final right = _parseFactor();
        if (op == '÷') {
          if (right == 0) throw StateError('Division by zero');
          left = left / right;
        } else {
          left = left * right;
        }
      } else {
        break;
      }
    }
    return left;
  }

  double _parseFactor() {
    if (isAtEnd) throw FormatException('Unexpected end');

    if (input[_pos] == '-') {
      _pos++;
      return -_parseFactor();
    }

    if (input[_pos] == '+') {
      _pos++;
      return _parseFactor();
    }

    if (input[_pos] == '(') {
      _pos++;
      final value = parseExpression();
      if (isAtEnd || input[_pos] != ')') {
        throw FormatException('Missing closing parenthesis');
      }
      _pos++;
      return value;
    }

    final start = _pos;
    while (!isAtEnd && (RegExp(r'[0-9.]').hasMatch(input[_pos]))) {
      _pos++;
    }
    if (start == _pos) throw FormatException('Expected number');
    return double.parse(input.substring(start, _pos));
  }
}
