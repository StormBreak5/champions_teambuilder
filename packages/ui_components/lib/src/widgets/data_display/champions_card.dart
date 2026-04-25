import 'package:flutter/material.dart';

import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';
import '../../tokens/champions_spacing.dart';

/// Container base para os elementos da interface (como os cards brancos da imagem).
class ChampionsCard extends StatelessWidget {
  const ChampionsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(ChampionsSpacing.md),
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  
  /// Se nulo, usa `surfaceElevated` do tema.
  final Color? backgroundColor;
  
  /// Se nulo, não possui borda.
  final Color? borderColor;

  /// Se nulo, usa o `ChampionsRadii.lg`.
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surfaceElevated,
        borderRadius: borderRadius ?? ChampionsRadii.lg,
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: child,
    );
  }
}
