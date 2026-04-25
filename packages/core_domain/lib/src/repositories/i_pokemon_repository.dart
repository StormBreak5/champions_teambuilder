import '../entities/pokemon_species.dart';
import '../errors/domain_errors.dart';
import '../value_objects/move.dart';

/// Contrato de acesso a dados de espécies e golpes.
///
/// A implementação concreta vive no `data_layer`.
abstract interface class IPokemonRepository {
  /// Busca espécie pelo número da Pokédex.
  ///
  /// Usa cache local primeiro (TTL 7 dias). Fallback: PokéAPI.
  /// Learnset filtrado por version-group scarlet-violet.
  Future<Result<PokemonSpecies>> getSpeciesByDex(int dexNumber);

  /// Busca espécies em cache local por nome parcial (case-insensitive).
  Future<List<PokemonSpecies>> searchByName(String query);

  /// Dados de um golpe pelo seu slug PokéAPI (ex: 'flamethrower').
  Future<Result<Move>> getMoveById(String moveId);
}
