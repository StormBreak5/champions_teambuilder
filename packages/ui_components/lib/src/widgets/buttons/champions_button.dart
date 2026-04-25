import 'package:flutter/material.dart';
import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';
import '../../tokens/champions_spacing.dart';

enum ChampionsButtonStyle { primary, secondary, inverted, outlined }

/// Botão customizado seguindo o Design System.
class ChampionsButton extends StatelessWidget {
  const ChampionsButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = ChampionsButtonStyle.primary,
    this.icon,
    this.isFullWidth = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final ChampionsButtonStyle style;
  final IconData? icon;
  final bool isFullWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;

    Color backgroundColor;
    Color textColor;
    Color borderColor = Colors.transparent;

    switch (style) {
      case ChampionsButtonStyle.primary:
        backgroundColor = colors.primary;
        textColor = colors.onPrimary;
        break;
      case ChampionsButtonStyle.secondary:
        backgroundColor = colors.background; // Cinza clarinho na imagem
        textColor = colors.textMain;
        break;
      case ChampionsButtonStyle.inverted:
        backgroundColor = colors.textMain; // Dark cinza
        textColor = colors.background;
        break;
      case ChampionsButtonStyle.outlined:
        backgroundColor = Colors.transparent;
        textColor = colors.textMain;
        borderColor = colors.border;
        break;
    }

    if (onPressed == null) {
      backgroundColor = colors.neutral.withValues(alpha: 0.3);
      textColor = colors.textMuted;
      borderColor = Colors.transparent;
    }

    Widget content = Text(
      label,
      style: textTheme.labelLarge?.copyWith(color: textColor),
    );

    if (icon != null) {
      content = Row(
        mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: textColor, size: 18),
          const SizedBox(width: ChampionsSpacing.xs),
          content,
        ],
      );
    }

    return Material(
      color: backgroundColor,
      borderRadius: style == ChampionsButtonStyle.outlined ? null : ChampionsRadii.sm,
      shape: style == ChampionsButtonStyle.outlined
          ? RoundedRectangleBorder(
              borderRadius: ChampionsRadii.sm,
              side: BorderSide(color: borderColor),
            )
          : null,
      child: InkWell(
        onTap: onPressed,
        borderRadius: ChampionsRadii.sm,
        child: Container(
          width: isFullWidth ? double.infinity : null,
          padding: const EdgeInsets.symmetric(
            horizontal: ChampionsSpacing.md,
            vertical: ChampionsSpacing.xs,
          ),
          alignment: Alignment.center,
          child: content,
        ),
      ),
    );
  }
}
