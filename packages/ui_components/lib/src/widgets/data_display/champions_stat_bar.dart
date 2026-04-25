import 'package:flutter/material.dart';
import '../../theme/champions_theme.dart';
import '../../tokens/champions_radii.dart';

/// Barra de progresso horizontal para Atributos (Stats) ou Stat Points (SP).
class ChampionsStatBar extends StatelessWidget {
  const ChampionsStatBar({
    super.key,
    required this.value,
    required this.maxValue,
    this.color,
    this.height = 8.0,
  });

  /// O valor atual preenchido.
  final int value;

  /// O valor máximo possível (usado para calcular a porcentagem).
  /// Ex: 255 para base stats, 32 para SP.
  final int maxValue;

  /// A cor da barra. Se nula, usa a cor primária.
  final Color? color;

  /// Altura da barra (default = 8.0).
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final pct = (value / maxValue).clamp(0.0, 1.0);
    final barColor = color ?? colors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: height,
          width: constraints.maxWidth,
          decoration: BoxDecoration(
            color: colors.surfaceElevated, // Cor de fundo da trilha
            borderRadius: ChampionsRadii.pill,
          ),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: pct,
            child: Container(
              decoration: BoxDecoration(
                color: barColor,
                borderRadius: ChampionsRadii.pill,
              ),
            ),
          ),
        );
      },
    );
  }
}
