import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

import 'sp_slider.dart';

/// Visão principal de configuração de um Pokémon no Team Builder.
/// Usa Abas (Tabs) para dividir as informações.
class PokemonConfigView extends StatelessWidget {
  const PokemonConfigView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;
    final textTheme = context.textTheme;

    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          // Header com informações do Pokémon
          Padding(
            padding: const EdgeInsets.all(ChampionsSpacing.md),
            child: Row(
              children: [
                ChampionsCard(
                  padding: const EdgeInsets.all(ChampionsSpacing.xs),
                  child: const Icon(LucideIcons.image, size: 64),
                ),
                const SizedBox(width: ChampionsSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Incineroar', style: textTheme.displayMedium),
                      Text('Lv. 50', style: textTheme.labelLarge?.copyWith(color: colors.textMuted)),
                      const SizedBox(height: ChampionsSpacing.xs),
                      ChampionsButton(
                        label: 'Change Species',
                        style: ChampionsButtonStyle.secondary,
                        isFullWidth: true,
                        onPressed: () {
                          _showModal(context, 'Select Pokémon');
                        },
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // TabBar
          TabBar(
            labelColor: colors.primary,
            unselectedLabelColor: colors.textMuted,
            indicatorColor: colors.primary,
            tabs: const [
              Tab(text: 'Atributos'),
              Tab(text: 'Batalha'),
            ],
          ),

          // TabBarView
          Expanded(
            child: TabBarView(
              children: [
                _buildStatsTab(context),
                _buildBattleTab(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(ChampionsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Stat Points (SP)', style: context.textTheme.displaySmall),
              Text('SP Restante: 32 / 66', style: context.textTheme.labelMedium?.copyWith(color: context.championsColors.primary)),
            ],
          ),
          const SizedBox(height: ChampionsSpacing.md),
          SpSlider(statName: 'HP', calculatedStatValue: 170, currentSp: 0, onAdd: () {}, onRemove: () {}),
          SpSlider(statName: 'Atk', calculatedStatValue: 183, currentSp: 32, onAdd: () {}, onRemove: () {}),
          SpSlider(statName: 'Def', calculatedStatValue: 110, currentSp: 0, onAdd: () {}, onRemove: () {}),
          SpSlider(statName: 'SpA', calculatedStatValue: 90, currentSp: 0, onAdd: () {}, onRemove: () {}),
          SpSlider(statName: 'SpD', calculatedStatValue: 112, currentSp: 2, onAdd: () {}, onRemove: () {}),
          SpSlider(statName: 'Spe', calculatedStatValue: 80, currentSp: 0, onAdd: () {}, onRemove: () {}),
        ],
      ),
    );
  }

  Widget _buildBattleTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(ChampionsSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSelectorRow(context, label: 'Ability', value: 'Intimidate (Hidden)', onTap: () => _showModal(context, 'Select Ability')),
          _buildSelectorRow(context, label: 'Item', value: 'Assault Vest', onTap: () => _showModal(context, 'Select Held Item')),
          _buildSelectorRow(context, label: 'Nature', value: 'Adamant (+Atk, -SpA)', onTap: () => _showModal(context, 'Select Nature')),
          
          const SizedBox(height: ChampionsSpacing.lg),
          Text('Moves', style: context.textTheme.displaySmall),
          const SizedBox(height: ChampionsSpacing.md),
          
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: ChampionsSpacing.sm,
            crossAxisSpacing: ChampionsSpacing.sm,
            childAspectRatio: 3,
            children: [
              _buildMoveSlot(context, 'Flare Blitz'),
              _buildMoveSlot(context, 'Knock Off'),
              _buildMoveSlot(context, 'Fake Out'),
              _buildMoveSlot(context, 'Parting Shot'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSelectorRow(BuildContext context, {required String label, required String value, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: ChampionsSpacing.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: ChampionsRadii.sm,
        child: ChampionsCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: context.textTheme.labelMedium?.copyWith(color: context.championsColors.textMuted)),
              Text(value, style: context.textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoveSlot(BuildContext context, String moveName) {
    return InkWell(
      onTap: () => _showModal(context, 'Select Move'),
      borderRadius: ChampionsRadii.sm,
      child: ChampionsCard(
        padding: const EdgeInsets.symmetric(horizontal: ChampionsSpacing.xs),
        child: Center(
          child: Text(
            moveName,
            style: context.textTheme.labelMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  void _showModal(BuildContext context, String title) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Container(
        height: 300,
        padding: const EdgeInsets.all(ChampionsSpacing.md),
        child: Column(
          children: [
            Text(title, style: context.textTheme.displaySmall),
            const SizedBox(height: ChampionsSpacing.md),
            const Text('Modal content placeholder...'),
          ],
        ),
      ),
    );
  }
}
