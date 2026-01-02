import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppContainer extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final Color color;
  final double radius;
  final Border? border;
  final List<BoxShadow>? shadow;

  const AppContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(12),
    this.color = AppColors.white,
    this.radius = 12,
    this.border,
    this.shadow,
    BoxDecoration? decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: border,
        boxShadow: shadow,
      ),
      child: child,
    );
  }
}
