import 'package:equatable/equatable.dart';

import '../value_objects/base_stats.dart';

/// Representa uma espécie de Pokémon (ex: Garchomp, Flutter Mane).
///
/// A identidade é definida pelo [dexNumber] — usado na Species Clause.
class PokemonSpecies extends Equatable {
  const PokemonSpecies({
    required this.dexNumber,
    required this.name,
    required this.baseStats,
    required this.learnset,
  });

  /// Número na Pokédex Nacional. Usado para checar a Species Clause.
  final int dexNumber;
  final String name;
  final BaseStats baseStats;

  /// IDs (slugs da PokéAPI) dos golpes que esta espécie pode aprender
  /// legalmente no formato VGC Play! (ex: ['flamethrower', 'earthquake']).
  final List<String> learnset;

  /// Retorna true se o golpe com [moveId] está no learnset legal da espécie.
  bool canLearn(String moveId) => learnset.contains(moveId);

  @override
  List<Object?> get props => [dexNumber];
}
