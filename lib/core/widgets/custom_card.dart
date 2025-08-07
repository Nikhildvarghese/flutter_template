import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final double? elevation;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  const CustomCard({
    Key? key,
    required this.child,
    this.padding,
    this.color,
    this.elevation,
    this.borderRadius,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color ?? Theme.of(context).cardTheme.color,
      elevation: elevation ?? Theme.of(context).cardTheme.elevation ?? 2,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ??
            BorderRadius.circular(
                Theme.of(context).cardTheme.shape?.borderRadius?.topLeft.x ??
                    12),
      ),
      child: InkWell(
        borderRadius: borderRadius ??
            BorderRadius.circular(
                Theme.of(context).cardTheme.shape?.borderRadius?.topLeft.x ??
                    12),
        onTap: onTap,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16.0),
          child: child,
        ),
      ),
    );
  }
}

extension on ShapeBorder? {
  get borderRadius => null;
}
