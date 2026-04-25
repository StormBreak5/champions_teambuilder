import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_components/ui_components.dart';

import '../widgets/architect_widgets.dart';

class PokemonArchitectPage extends StatefulWidget {
  const PokemonArchitectPage({super.key});

  @override
  State<PokemonArchitectPage> createState() => _PokemonArchitectPageState();
}

class _PokemonArchitectPageState extends State<PokemonArchitectPage> {
  int _hpSp = 32;
  int _atkSp = 0;
  int _defSp = 14;
  int _spaSp = 12;
  int _spdSp = 0;
  int _speSp = 8;

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Team Architect',
          style: TextStyle(
            color: colors.primary,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(LucideIcons.activity), onPressed: () {}),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(ChampionsSpacing.md),
            child: Column(
          children: [
            _buildProfileHeader(context),
            const SizedBox(height: ChampionsSpacing.md),
            _buildAbilitySection(context),
            const SizedBox(height: ChampionsSpacing.md),
            _buildStatSpreadSection(context),
            const SizedBox(height: ChampionsSpacing.md),
            _buildMovesetSection(context),
            const SizedBox(height: 40),
          ],
        ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final colors = context.championsColors;
    return ChampionsCard(
      child: Column(
        children: [
          // Big Circle Sprite
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.background,
              border: Border.all(color: colors.border, width: 4),
            ),
            child: const Icon(LucideIcons.image, size: 48),
          ),
          const SizedBox(height: ChampionsSpacing.sm),
          Text('Flutter Mane', style: context.textTheme.displayLarge),
          const SizedBox(height: ChampionsSpacing.xs),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChampionsTypeBadge(type: 'ghost', isLightVariant: true, icon: LucideIcons.ghost),
              SizedBox(width: 8),
              ChampionsTypeBadge(type: 'fairy', isLightVariant: true, icon: LucideIcons.star),
            ],
          ),
          const SizedBox(height: ChampionsSpacing.md),
          // Held Item Button
          InkWell(
            onTap: () {},
            borderRadius: ChampionsRadii.sm,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: colors.primary.withValues(alpha: 0.05),
                borderRadius: ChampionsRadii.sm,
                border: Border.all(color: colors.primary.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.backpack, size: 16, color: colors.primary),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('HELD ITEM', style: context.textTheme.labelSmall?.copyWith(color: colors.textMuted, fontSize: 8)),
                      Text('Booster Energy', style: context.textTheme.labelMedium),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildAbilitySection(BuildContext context) {
    final colors = context.championsColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(LucideIcons.shield, color: colors.primary, size: 20),
            const SizedBox(width: 8),
            Text('Ability', style: context.textTheme.displaySmall),
          ],
        ),
        const SizedBox(height: ChampionsSpacing.sm),
        InkWell(
          onTap: () {},
          borderRadius: ChampionsRadii.sm,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: colors.border),
              borderRadius: ChampionsRadii.sm,
              color: colors.surface,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Protosynthesis', style: context.textTheme.bodyLarge),
                Icon(LucideIcons.chevronDown, color: colors.textMuted),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatSpreadSection(BuildContext context) {
    final colors = context.championsColors;
    final totalSp = _hpSp + _atkSp + _defSp + _spaSp + _spdSp + _speSp;

    return ChampionsCard(
      padding: const EdgeInsets.all(ChampionsSpacing.md),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.slidersHorizontal, color: colors.primary, size: 20),
                  const SizedBox(width: 8),
                  Text('Stat Spread', style: context.textTheme.displaySmall),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: ChampionsRadii.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('SP SPENT', style: context.textTheme.labelSmall?.copyWith(fontSize: 8, color: colors.textMuted)),
                    Text(
                      '$totalSp / 66',
                      style: context.textTheme.labelMedium?.copyWith(color: colors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: ChampionsSpacing.md),
          SpStatSlider(statLabel: 'HP', currentSp: _hpSp, onChanged: (v) => setState(() => _hpSp = v)),
          SpStatSlider(statLabel: 'ATK', currentSp: _atkSp, onChanged: (v) => setState(() => _atkSp = v)),
          SpStatSlider(statLabel: 'DEF', currentSp: _defSp, onChanged: (v) => setState(() => _defSp = v)),
          SpStatSlider(statLabel: 'SPA', currentSp: _spaSp, onChanged: (v) => setState(() => _spaSp = v)),
          SpStatSlider(statLabel: 'SPD', currentSp: _spdSp, onChanged: (v) => setState(() => _spdSp = v)),
          SpStatSlider(statLabel: 'SPE', currentSp: _speSp, onChanged: (v) => setState(() => _speSp = v)),
        ],
      ),
    );
  }

  Widget _buildMovesetSection(BuildContext context) {
    final colors = context.championsColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(LucideIcons.swords, color: colors.primary, size: 20),
            const SizedBox(width: 8),
            Text('Moveset', style: context.textTheme.displaySmall),
          ],
        ),
        const SizedBox(height: ChampionsSpacing.sm),
        MoveSlotCard(
          moveName: 'Dazzling Gleam',
          type: 'fairy',
          category: 'special',
          onTap: () {},
        ),
        MoveSlotCard(
          moveName: 'Shadow Ball',
          type: 'ghost',
          category: 'special',
          onTap: () {},
        ),
        MoveSlotCard(
          moveName: 'Moonblast',
          type: 'fairy',
          category: 'special',
          onTap: () {},
        ),
        MoveSlotCard(
          moveName: 'Protect',
          type: 'normal',
          category: 'status',
          onTap: () {},
        ),
      ],
    );
  }
}
