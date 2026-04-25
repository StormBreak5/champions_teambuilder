import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';

/// Um card com bordas tracejadas, usado para slots vazios ou ações de adição.
class ChampionsDottedCard extends StatelessWidget {
  const ChampionsDottedCard({
    super.key,
    required this.child,
    required this.onTap,
  });

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    return InkWell(
      onTap: onTap,
      borderRadius: ChampionsRadii.lg,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          radius: ChampionsRadii.lgRadius,
          dashPattern: const <double>[8, 4],
          color: colors.border,
          strokeWidth: 2,
          padding: EdgeInsets.zero,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surfaceElevated.withValues(alpha: 0.5),
            borderRadius: ChampionsRadii.lg,
          ),
          child: child,
        ),
      ),
    );
  }
}
