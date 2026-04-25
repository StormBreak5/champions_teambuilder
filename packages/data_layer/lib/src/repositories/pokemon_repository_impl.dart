import 'package:core_domain/core_domain.dart';

import '../database/app_database.dart';
import '../mappers/pokemon_mapper.dart';
import '../sources/pokeapi_client.dart';
import '../sources/pokeapi_dto.dart';

class PokemonRepositoryImpl implements IPokemonRepository {
  const PokemonRepositoryImpl(this._db, this._client, this._mapper);

  final AppDatabase _db;
  final PokeApiClient _client;
  final PokemonMapper _mapper;

  @override
  Future<Result<PokemonSpecies>> getSpeciesByDex(int dexNumber) async {
    // 1. Cache local primeiro
    final cached = await _db.pokemonCacheDao.getCached(dexNumber);
    if (cached != null) {
      return Success(_mapper.fromCacheRow(cached));
    }

    // 2. Fallback: PokéAPI
    final result = await _client.fetchPokemon(dexNumber);

    if (result is Failure) {
      return Failure((result as Failure<PokemonDto>).error);
    }

    final dto = (result as Success<PokemonDto>).value;
    final species = _mapper.fromDto(dto, dexNumber);

    // 3. Persistir no cache silenciosamente
    try {
      await _db.pokemonCacheDao.upsert(_mapper.toCacheCompanion(species));
    } catch (_) {
      // Falha no cache não bloqueia o retorno
    }

    return Success(species);
  }

  @override
  Future<List<PokemonSpecies>> searchByName(String query) async {
    final rows = await _db.pokemonCacheDao.searchByName(query);
    return rows.map(_mapper.fromCacheRow).toList();
  }

  @override
  Future<Result<Move>> getMoveById(String moveId) async {
    // TODO: implementar busca de dados do golpe via GET /move/{moveId}
    return const Failure(
      NetworkError('getMoveById não implementado nesta versão.'),
    );
  }
}
