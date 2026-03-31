import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';

class GlowPanel extends StatelessWidget {
  const GlowPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
    this.backgroundColor,
    this.borderColor,
    this.glowColor,
    this.gradient,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? glowColor;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final panelColor = backgroundColor ?? LaundryColors.surfaceRaised;
    final lineColor = borderColor ?? Colors.white.withValues(alpha: 0.06);
    final auraColor = glowColor ?? LaundryColors.shadow;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: auraColor.withValues(alpha: 0.22),
            blurRadius: 28,
            spreadRadius: -6,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          color: panelColor,
          gradient: gradient,
          border: Border.all(color: lineColor),
        ),
        child: child,
      ),
    );
  }
}
