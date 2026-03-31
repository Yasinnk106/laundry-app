import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:laundry_app/app/theme/app_theme.dart';

class FrostedPanel extends StatelessWidget {
  const FrostedPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
    this.alignment,
    this.backgroundColor,
    this.gradient,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final AlignmentGeometry? alignment;
  final Color? backgroundColor;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          alignment: alignment,
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            color: backgroundColor ?? LaundryColors.frost,
            gradient: gradient,
            border: Border.all(color: LaundryColors.line, width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: LaundryColors.shadow,
                blurRadius: 24,
                offset: Offset(0, 18),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
