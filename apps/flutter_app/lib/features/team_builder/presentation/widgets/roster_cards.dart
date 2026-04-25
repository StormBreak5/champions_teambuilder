import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

class EmptyRosterCard extends StatelessWidget {
  const EmptyRosterCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ChampionsSpacing.sm),
      child: ChampionsDottedCard(
          onTap: onTap,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: context.championsColors.textMain.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.plus,
                    color: context.championsColors.textMain,
                  ),
                ),
                const SizedBox(height: ChampionsSpacing.xs),
                Text(
                  'Add Pokemon',
                  style: context.textTheme.labelLarge,
                ),
              ],
            ),
          ),
      ),
    );
  }
}

class FilledRosterCard extends StatelessWidget {
  const FilledRosterCard({
    super.key,
    required this.onTap,
    required this.pokemonName,
    required this.types,
    required this.item,
    required this.ability,
    required this.moves,
  });

  final VoidCallback onTap;
  final String pokemonName;
  final List<String> types;
  final String item;
  final String ability;
  final List<String> moves;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: ChampionsSpacing.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: ChampionsRadii.lg,
        child: ChampionsCard(
          padding: const EdgeInsets.all(ChampionsSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Types and Ability
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: types.map((t) => Padding(
                      padding: const EdgeInsets.only(right: 4.0),
                      child: ChampionsTypeBadge(type: t),
                    )).toList(),
                  ),
                  // Ability Badge (Substituindo Tera Type conforme pedido)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: colors.background,
                      borderRadius: ChampionsRadii.sm,
                    ),
                    child: Row(
                      children: [
                        Icon(LucideIcons.shield, size: 12, color: colors.textMuted),
                        const SizedBox(width: 4),
                        Text(
                          ability,
                          style: textTheme.labelSmall?.copyWith(color: colors.textMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ChampionsSpacing.md),
              
              // Middle Row: Sprite, Name, Item
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [colors.primary.withValues(alpha: 0.3), Colors.transparent],
                      ),
                    ),
                    child: const Icon(LucideIcons.image, size: 32), // Placeholder Sprite
                  ),
                  const SizedBox(width: ChampionsSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pokemonName, style: textTheme.displaySmall),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(LucideIcons.backpack, size: 14, color: colors.textMuted),
                            const SizedBox(width: 4),
                            Text(
                              item,
                              style: textTheme.bodySmall?.copyWith(color: colors.textMuted),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: ChampionsSpacing.md),

              // Bottom Row: 4 Moves Grid (Responsive)
              LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = (constraints.maxWidth - 4) / 2;
                  return Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: moves.map((m) => Container(
                      width: itemWidth,
                      height: 32, // Altura visual travada
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: colors.background,
                        borderRadius: ChampionsRadii.sm,
                      ),
                      child: Text(
                        m, 
                        style: textTheme.labelMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
