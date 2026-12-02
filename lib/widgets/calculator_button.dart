import 'package:flutter/material.dart';

enum CalculatorButtonVariant {
  normal,
  operator,
  backspace,
  equals,
}

/// Reusable neumorphic calculator key button matching the soft lavender theme.
class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    this.label,
    this.icon,
    required this.onTap,
    this.onLongPress,
    this.variant = CalculatorButtonVariant.normal,
    this.flex = 1,
  }) : assert(label != null || icon != null);

  final String? label;
  final IconData? icon;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final CalculatorButtonVariant variant;
  final int flex;

  static const Color _normalBg = Color(0xFFE8E9F7);
  static const Color _operatorBg = Color(0xFFD5D7EE);
  static const Color _normalFg = Color(0xFF3E3D5E);
  static const Color _backspaceBg = Color(0xFFFFD2CB);
  static const Color _backspaceFg = Color(0xFFF16A5A);
  static const Color _equalsBg = Color(0xFF4E4D76);

  @override
  Widget build(BuildContext context) {
    final (Color backgroundColor, Color foregroundColor) = switch (variant) {
      CalculatorButtonVariant.normal => (_normalBg, _normalFg),
      CalculatorButtonVariant.operator => (_operatorBg, _normalFg),
      CalculatorButtonVariant.backspace => (_backspaceBg, _backspaceFg),
      CalculatorButtonVariant.equals => (_equalsBg, Colors.white),
    };

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(7),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(
                color: Colors.white,
                offset: Offset(-3, -3),
                blurRadius: 7,
              ),
              BoxShadow(
                color: Color(0xFFCFCFE6),
                offset: Offset(4, 4),
                blurRadius: 8,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(26),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              onLongPress: onLongPress,
              borderRadius: BorderRadius.circular(26),
              child: Center(
                child: icon != null
                    ? Icon(icon, color: foregroundColor, size: 24)
                    : Text(
                        label!,
                        style: TextStyle(
                          fontSize: variant == CalculatorButtonVariant.equals
                              ? 30
                              : 22,
                          fontWeight: FontWeight.w500,
                          color: foregroundColor,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
