import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_components/ui_components.dart';

class TeamListPage extends StatelessWidget {
  const TeamListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Teams'),
        actions: [
          ChampionsIconButton(
            icon: LucideIcons.plus,
            onPressed: () => context.push('/builder'),
            style: ChampionsIconButtonStyle.primary,
          ),
          const SizedBox(width: ChampionsSpacing.md),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(ChampionsSpacing.md),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ChampionsSearchField(hintText: 'Search for a team or Pokémon...'),
              const SizedBox(height: ChampionsSpacing.lg),
              
              Text(
                'Recent Teams',
                style: context.textTheme.displaySmall,
              ),
              const SizedBox(height: ChampionsSpacing.md),

              // Placeholder Card demonstrando os componentes
              ChampionsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'VGC Rain Team',
                          style: context.textTheme.displaySmall?.copyWith(
                            color: context.championsColors.primary,
                          ),
                        ),
                        ChampionsIconButton(
                          icon: LucideIcons.trash2,
                          style: ChampionsIconButtonStyle.neutral,
                          size: 32,
                          onPressed: () {},
                        ),
                      ],
                    ),
                    const SizedBox(height: ChampionsSpacing.sm),
                    Text(
                      'Pelipper, Archaludon, Amoonguss...',
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.championsColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: ChampionsSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ChampionsButton(
                          label: 'Edit Team',
                          icon: LucideIcons.pencil,
                          style: ChampionsButtonStyle.outlined,
                          onPressed: () => context.push('/builder'),
                        ),
                        const SizedBox(width: ChampionsSpacing.sm),
                        ChampionsButton(
                          label: 'Export',
                          icon: LucideIcons.share,
                          style: ChampionsButtonStyle.primary,
                          onPressed: () {},
                        ),
                      ],
                    )
                  ],
                ),
              ),
              
              const SizedBox(height: ChampionsSpacing.lg),
              
              // Demonstração da Stat Bar
              Text(
                'UI Component Check:',
                style: context.textTheme.labelMedium,
              ),
              const SizedBox(height: ChampionsSpacing.xs),
              const ChampionsStatBar(value: 85, maxValue: 100),
              const SizedBox(height: ChampionsSpacing.xs),
              ChampionsStatBar(
                value: 30, 
                maxValue: 100, 
                color: context.championsColors.secondary,
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
