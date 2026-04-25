import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/pokemon_cache_table.dart';

part 'pokemon_cache_dao.g.dart';

const _cacheTtlMs = 7 * 24 * 60 * 60 * 1000; // 7 dias

@DriftAccessor(tables: [PokemonCacheTable])
class PokemonCacheDao extends DatabaseAccessor<AppDatabase>
    with _$PokemonCacheDaoMixin {
  PokemonCacheDao(super.db);

  /// Retorna o cache se existir e não tiver expirado (TTL 7 dias).
  Future<PokemonCacheRow?> getCached(int dexNumber) async {
    final row = await (select(pokemonCacheTable)
          ..where((p) => p.dexNumber.equals(dexNumber)))
        .getSingleOrNull();

    if (row == null) return null;

    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - row.cachedAt > _cacheTtlMs) {
      await (delete(pokemonCacheTable)
            ..where((p) => p.dexNumber.equals(dexNumber)))
          .go();
      return null;
    }

    return row;
  }

  Future<void> upsert(PokemonCacheTableCompanion entry) =>
      into(pokemonCacheTable).insertOnConflictUpdate(entry);

  Future<List<PokemonCacheRow>> searchByName(String query) =>
      (select(pokemonCacheTable)
            ..where((p) => p.name.like('%${query.toLowerCase()}%')))
          .get();
}
