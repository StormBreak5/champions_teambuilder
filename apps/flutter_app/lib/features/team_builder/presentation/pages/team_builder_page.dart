import 'package:flutter/material.dart';
import 'package:ui_components/ui_components.dart';

import '../widgets/pokemon_config_view.dart';
import '../widgets/team_roster_slot.dart';

/// Tela principal do Builder onde se gerencia a equipe de 6 Pokémon.
class TeamBuilderPage extends StatefulWidget {
  const TeamBuilderPage({super.key});

  @override
  State<TeamBuilderPage> createState() => _TeamBuilderPageState();
}

class _TeamBuilderPageState extends State<TeamBuilderPage> {
  int _activeSlot = 0; // Qual slot dos 6 está ativo agora

  @override
  Widget build(BuildContext context) {
    final colors = context.championsColors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Team'),
        actions: [
          ChampionsButton(
            label: 'Save',
            icon: LucideIcons.save,
            style: ChampionsButtonStyle.primary,
            onPressed: () {},
          ),
          const SizedBox(width: ChampionsSpacing.sm),
        ],
      ),
      body: Column(
        children: [
          // Barra de Roster (Os 6 Slots)
          Container(
            color: colors.surfaceElevated,
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: ChampionsSpacing.sm,
                vertical: ChampionsSpacing.xs,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return TeamRosterSlot(
                  isActive: index == _activeSlot,
                  // Simulando que os 2 primeiros tem pokémon e os outros estão vazios
                  pokemonSpriteUrl: index < 2 ? 'url_mock' : null, 
                  onTap: () {
                    setState(() {
                      _activeSlot = index;
                    });
                  },
                );
              },
            ),
          ),
          
          // Conteúdo do Pokémon Selecionado
          Expanded(
            child: _activeSlot < 2 
                ? const PokemonConfigView() 
                : _buildEmptyState(context),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final colors = context.championsColors;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.ghost, size: 64, color: colors.border),
          const SizedBox(height: ChampionsSpacing.md),
          Text(
            'Empty Slot',
            style: context.textTheme.displayMedium?.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: ChampionsSpacing.lg),
          ChampionsButton(
            label: 'Add Pokémon',
            icon: LucideIcons.plus,
            style: ChampionsButtonStyle.primary,
            onPressed: () {
              // No futuro: Abre modal de busca da PokéAPI / Cache
            },
          )
        ],
      ),
    );
  }
}
