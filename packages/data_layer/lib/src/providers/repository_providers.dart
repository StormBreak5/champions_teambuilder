import 'package:core_domain/core_domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/app_database.dart';
import '../mappers/pokemon_mapper.dart';
import '../mappers/team_mapper.dart';
import '../repositories/pokemon_repository_impl.dart';
import '../repositories/team_repository_impl.dart';
import '../sources/pokeapi_client.dart';

part 'repository_providers.g.dart';

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
PokeApiClient pokeApiClient(Ref ref) => PokeApiClient();

@Riverpod(keepAlive: true)
ITeamRepository teamRepository(Ref ref) => TeamRepositoryImpl(
      ref.watch(appDatabaseProvider),
      const TeamMapper(),
    );

@Riverpod(keepAlive: true)
IPokemonRepository pokemonRepository(Ref ref) => PokemonRepositoryImpl(
      ref.watch(appDatabaseProvider),
      ref.watch(pokeApiClientProvider),
      const PokemonMapper(),
    );
