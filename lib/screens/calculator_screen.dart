import 'package:flutter/material.dart';

import '../logic/calculator_engine.dart';
import '../widgets/calculator_button.dart';

/// Main calculator screen with soft lavender neumorphic styling.
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorEngine _engine = CalculatorEngine();

  static const Color _backgroundColor = Color(0xFFECECF8);
  static const Color _recessedBg = Color(0xFFE4E5F4);
  static const Color _primaryText = Color(0xFF3E3D5E);
  static const Color _secondaryText = Color(0xFF5C5A7E);

  void _update(VoidCallback action) {
    setState(action);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 6, bottom: 8),
                  child: Text(
                    'Casio fx-82',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: _secondaryText,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xFFD3D4EA),
                        width: 1.2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: CustomPaint(
                        painter: const _InsetShadowPainter(radius: 24),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                const Color(0xFFD7D8EE).withValues(alpha: 0.45),
                                _recessedBg.withValues(alpha: 0.25),
                                Colors.white.withValues(alpha: 0.25),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: Text(
                                _engine.expression,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w400,
                                  color: _secondaryText,
                                ),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (_engine.hasResult)
                                  const Padding(
                                    padding: EdgeInsets.only(right: 10),
                                    child: Text(
                                      '=',
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w500,
                                        color: _primaryText,
                                      ),
                                    ),
                                  ),
                                Expanded(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      _engine.display,
                                      maxLines: 1,
                                      style: const TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.w700,
                                        color: _primaryText,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              ),
              Expanded(
                flex: 7,
                child: Column(
                  children: [
                    _buildRow([
                      CalculatorButton(
                        label: '(',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputParenthesis('(')),
                      ),
                      CalculatorButton(
                        label: ')',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputParenthesis(')')),
                      ),
                      CalculatorButton(
                        label: '√',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(_engine.applySquareRoot),
                      ),
                      CalculatorButton(
                        label: 'x²',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(_engine.applySquare),
                      ),
                    ]),
                    _buildRow([
                      CalculatorButton(
                        label: '%',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(_engine.applyPercent),
                      ),
                      CalculatorButton(
                        label: '÷',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputOperator('÷')),
                      ),
                      CalculatorButton(
                        label: '×',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputOperator('×')),
                      ),
                      CalculatorButton(
                        icon: Icons.backspace_rounded,
                        variant: CalculatorButtonVariant.backspace,
                        onTap: () => _update(_engine.backspace),
                        onLongPress: () => _update(_engine.clear),
                      ),
                    ]),
                    _buildRow([
                      CalculatorButton(
                        label: '7',
                        onTap: () => _update(() => _engine.inputDigit('7')),
                      ),
                      CalculatorButton(
                        label: '8',
                        onTap: () => _update(() => _engine.inputDigit('8')),
                      ),
                      CalculatorButton(
                        label: '9',
                        onTap: () => _update(() => _engine.inputDigit('9')),
                      ),
                      CalculatorButton(
                        label: '-',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputOperator('-')),
                      ),
                    ]),
                    _buildRow([
                      CalculatorButton(
                        label: '4',
                        onTap: () => _update(() => _engine.inputDigit('4')),
                      ),
                      CalculatorButton(
                        label: '5',
                        onTap: () => _update(() => _engine.inputDigit('5')),
                      ),
                      CalculatorButton(
                        label: '6',
                        onTap: () => _update(() => _engine.inputDigit('6')),
                      ),
                      CalculatorButton(
                        label: '+',
                        variant: CalculatorButtonVariant.operator,
                        onTap: () => _update(() => _engine.inputOperator('+')),
                      ),
                    ]),
                    Expanded(
                      flex: 2,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              children: [
                                _buildRow([
                                  CalculatorButton(
                                    label: '1',
                                    onTap: () =>
                                        _update(() => _engine.inputDigit('1')),
                                  ),
                                  CalculatorButton(
                                    label: '2',
                                    onTap: () =>
                                        _update(() => _engine.inputDigit('2')),
                                  ),
                                  CalculatorButton(
                                    label: '3',
                                    onTap: () =>
                                        _update(() => _engine.inputDigit('3')),
                                  ),
                                ]),
                                _buildRow([
                                  CalculatorButton(
                                    label: '0',
                                    flex: 2,
                                    onTap: () =>
                                        _update(() => _engine.inputDigit('0')),
                                  ),
                                  CalculatorButton(
                                    label: '.',
                                    onTap: () => _update(_engine.inputDecimal),
                                  ),
                                ]),
                              ],
                            ),
                          ),
                          CalculatorButton(
                            label: '=',
                            variant: CalculatorButtonVariant.equals,
                            onTap: () => _update(_engine.evaluate),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<Widget> children) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

/// Paints inner shadows along the edges to give the display a sunken effect.
class _InsetShadowPainter extends CustomPainter {
  const _InsetShadowPainter({required this.radius});

  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final outer = Rect.fromLTWH(-40, -40, size.width + 80, size.height + 80);
    final inner = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final ringPath = Path()
      ..addRect(outer)
      ..addRRect(inner)
      ..fillType = PathFillType.evenOdd;

    // Ambient inner shadow on all 4 sides for uniform recessed depth.
    canvas.drawPath(
      ringPath,
      Paint()
        ..color = const Color(0xFFB4B6D8)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12),
    );

    // Stronger top-left directional inner shadow.
    canvas.save();
    canvas.translate(6, 6);
    canvas.drawPath(
      ringPath,
      Paint()
        ..color = const Color(0xFFA7A9CF)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
    );
    canvas.restore();

    // Subtle bottom-right inner rim highlight.
    canvas.save();
    canvas.translate(-3, -3);
    canvas.drawPath(
      ringPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.8)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _InsetShadowPainter oldDelegate) {
    return oldDelegate.radius != radius;
  }
}
