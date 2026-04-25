import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

/// Controle deslizante customizado para alocação de Stat Points (SP).
class SpSlider extends StatelessWidget {
  const SpSlider({
    super.key,
    required this.statName,
    required this.calculatedStatValue,
    required this.currentSp,
    required this.onAdd,
    required this.onRemove,
    this.maxSpPerStat = 32,
    this.isMaxed = false, // Se atingiu o limite de 66 SP do time
  });

  final String statName;
  final int calculatedStatValue;
  final int currentSp;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final int maxSpPerStat;
  final bool isMaxed;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colors = context.championsColors;

    final disableAdd = currentSp >= maxSpPerStat || isMaxed;
    final disableRemove = currentSp <= 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: ChampionsSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox(
                width: 48,
                child: Text(
                  statName.toUpperCase(),
                  style: textTheme.labelLarge?.copyWith(color: colors.textMuted),
                ),
              ),
              const SizedBox(width: ChampionsSpacing.xs),
              Text(
                '$calculatedStatValue',
                style: textTheme.displayMedium?.copyWith(fontSize: 18),
              ),
              const Spacer(),
              _buildControlBtn(
                icon: LucideIcons.minus,
                onTap: disableRemove ? null : onRemove,
                colors: colors,
              ),
              const SizedBox(width: ChampionsSpacing.sm),
              SizedBox(
                width: 24,
                child: Text(
                  '$currentSp',
                  textAlign: TextAlign.center,
                  style: textTheme.labelLarge?.copyWith(
                    color: currentSp > 0 ? colors.primary : colors.textMain,
                  ),
                ),
              ),
              const SizedBox(width: ChampionsSpacing.sm),
              _buildControlBtn(
                icon: LucideIcons.plus,
                onTap: disableAdd ? null : onAdd,
                colors: colors,
              ),
            ],
          ),
          const SizedBox(height: ChampionsSpacing.xxs),
          ChampionsStatBar(
            value: currentSp,
            maxValue: maxSpPerStat,
            color: currentSp == maxSpPerStat ? colors.tertiary : colors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildControlBtn({
    required IconData icon,
    required VoidCallback? onTap,
    required ChampionsColors colors,
  }) {
    return Material(
      color: onTap == null ? colors.surfaceElevated : colors.background,
      borderRadius: ChampionsRadii.sm,
      child: InkWell(
        onTap: onTap,
        borderRadius: ChampionsRadii.sm,
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Icon(
            icon,
            size: 16,
            color: onTap == null ? colors.textMuted : colors.textMain,
          ),
        ),
      ),
    );
  }
}
