import 'package:flutter/material.dart';
import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';

enum ChampionsIconButtonStyle { primary, secondary, tertiary, neutral }

/// Botão de ícone circular seguindo o Design System.
class ChampionsIconButton extends StatelessWidget {
  const ChampionsIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.style = ChampionsIconButtonStyle.primary,
    this.size = 40.0,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final ChampionsIconButtonStyle style;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    Color backgroundColor;
    Color iconColor;

    switch (style) {
      case ChampionsIconButtonStyle.primary:
        backgroundColor = colors.primary;
        iconColor = colors.onPrimary;
        break;
      case ChampionsIconButtonStyle.secondary:
        backgroundColor = colors.secondary;
        iconColor = colors.onSecondary;
        break;
      case ChampionsIconButtonStyle.tertiary:
        backgroundColor = colors.tertiary;
        iconColor = colors.onTertiary;
        break;
      case ChampionsIconButtonStyle.neutral:
        backgroundColor = colors.neutral;
        iconColor = colors.onNeutral;
        break;
    }

    if (onPressed == null) {
      backgroundColor = colors.neutral.withValues(alpha: 0.3);
      iconColor = colors.textMuted;
    }

    return Material(
      color: backgroundColor,
      borderRadius: ChampionsRadii.pill,
      child: InkWell(
        onTap: onPressed,
        borderRadius: ChampionsRadii.pill,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, color: iconColor, size: size * 0.5),
        ),
      ),
    );
  }
}
