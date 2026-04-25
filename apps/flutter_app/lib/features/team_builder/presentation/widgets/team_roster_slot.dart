import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

/// Um slot individual na barra do time. Mostra um "+" se vazio ou a sprite do Pokémon.
class TeamRosterSlot extends StatelessWidget {
  const TeamRosterSlot({
    super.key,
    required this.isActive,
    required this.onTap,
    this.pokemonSpriteUrl,
    this.pokemonName,
  });

  final bool isActive;
  final VoidCallback onTap;
  final String? pokemonSpriteUrl;
  final String? pokemonName;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    final isEmpty = pokemonSpriteUrl == null;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 56,
        height: 56,
        margin: const EdgeInsets.symmetric(horizontal: ChampionsSpacing.xxs),
        decoration: BoxDecoration(
          color: isActive ? colors.surfaceElevated : colors.background,
          border: Border.all(
            color: isActive ? colors.primary : colors.border,
            width: isActive ? 2 : 1,
          ),
          borderRadius: ChampionsRadii.sm,
        ),
        child: Center(
          child: isEmpty
              ? Icon(LucideIcons.plus, color: colors.textMuted)
              : const Icon(LucideIcons.image, size: 28), // Placeholder para Imagem
        ),
      ),
    );
  }
}
