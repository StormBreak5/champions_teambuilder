import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_components/ui_components.dart';

import '../widgets/roster_cards.dart';

class TeamRosterPage extends StatelessWidget {
  const TeamRosterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.menu),
          onPressed: () {},
        ),
        title: const Text('VGC WORLDS SQUAD', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.activity),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(ChampionsSpacing.md),
              sliver: SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Team Roster', style: context.textTheme.displaySmall),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: context.championsColors.background,
                        borderRadius: ChampionsRadii.pill,
                      ),
                      child: Text(
                        '2/6 Selected',
                        style: context.textTheme.labelMedium?.copyWith(color: context.championsColors.textMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: ChampionsSpacing.md),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 450,
                  mainAxisSpacing: ChampionsSpacing.md,
                  crossAxisSpacing: ChampionsSpacing.md,
                  mainAxisExtent: 260, // Aumentado para evitar overflow de 3 pixels
                ),
                delegate: SliverChildListDelegate([
                  FilledRosterCard(
                    pokemonName: 'Flutter Mane',
                    types: const ['ghost', 'fairy'],
                    ability: 'Protosynthesis',
                    item: 'Booster Energy',
                    moves: const ['Shadow Ball', 'Moonblast', 'Dazzling Gleam', 'Protect'],
                    onTap: () => context.push('/architect'),
                  ),
                  FilledRosterCard(
                    pokemonName: 'Iron Hands',
                    types: const ['fighting', 'electric'],
                    ability: 'Quark Drive',
                    item: 'Assault Vest',
                    moves: const ['Fake Out', 'Drain Punch', 'Wild Charge', 'Heavy Slam'],
                    onTap: () => context.push('/architect'),
                  ),
                  EmptyRosterCard(onTap: () {}),
                  EmptyRosterCard(onTap: () {}),
                  EmptyRosterCard(onTap: () {}),
                  EmptyRosterCard(onTap: () {}),
                ]),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)), // Placeholder for bottom nav
          ],
        ),
          ),
        ),
      ),
    );
  }
}
