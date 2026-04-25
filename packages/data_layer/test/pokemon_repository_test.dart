import 'package:core_domain/core_domain.dart';
import 'package:data_layer/src/database/app_database.dart';
import 'package:data_layer/src/mappers/pokemon_mapper.dart';
import 'package:data_layer/src/repositories/pokemon_repository_impl.dart';
import 'package:data_layer/src/sources/pokeapi_client.dart';
import 'package:drift/native.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_test/flutter_test.dart';

extension ResultUnpack<T> on Result<T> {
  R when<R>({
    required R Function(T value) success,
    required R Function(DomainError error) failure,
  }) {
    if (this is Success<T>) return success((this as Success<T>).value);
    return failure((this as Failure<T>).error);
  }
}

void main() {
  late AppDatabase db;
  late PokemonRepositoryImpl repository;

  // Mock API para retornar um Pikachu fake (dex=25)
  final mockClient = MockClient((request) async {
    if (request.url.pathSegments.last == '25') {
      return http.Response(
        '''
        {
          "name": "pikachu",
          "stats": [
            {"base_stat": 35, "stat": {"name": "hp"}},
            {"base_stat": 55, "stat": {"name": "attack"}},
            {"base_stat": 40, "stat": {"name": "defense"}},
            {"base_stat": 50, "stat": {"name": "special-attack"}},
            {"base_stat": 50, "stat": {"name": "special-defense"}},
            {"base_stat": 90, "stat": {"name": "speed"}}
          ],
          "moves": []
        }
        ''',
        200,
      );
    }
    return http.Response('Not Found', 404);
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = PokemonRepositoryImpl(
      db,
      PokeApiClient(httpClient: mockClient),
      const PokemonMapper(),
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('PokemonRepositoryImpl / Cache —', () {
    test('Busca na API (cache miss) e depois do banco local (cache hit)',
        () async {
      // 1ª busca: DB vazio, bate na API
      final res1 = await repository.getSpeciesByDex(25);
      final pika1 = res1.when(
        success: (p) => p,
        failure: (e) => throw StateError('Falha: $e'),
      );
      expect(pika1.name, 'pikachu');
      expect(pika1.baseStats.speed, 90);

      // Verificando que foi salvo no banco (cache)
      final row = await db.pokemonCacheDao.getCached(25);
      expect(row, isNotNull);
      expect(row!.name, 'pikachu');

      // 2ª busca: Cache hit (se a API mockada fosse desligada, ainda funcionaria)
      final res2 = await repository.getSpeciesByDex(25);
      final pika2 = res2.when(
        success: (p) => p,
        failure: (e) => throw StateError('Falha: $e'),
      );
      expect(pika2.name, 'pikachu');
    });

    test('searchByName retorna resultados salvos no cache', () async {
      // Força o cache do pikachu
      await repository.getSpeciesByDex(25);

      final results = await repository.searchByName('pika');
      expect(results.length, 1);
      expect(results.first.name, 'pikachu');

      final resultsEmpty = await repository.searchByName('charmander');
      expect(resultsEmpty, isEmpty);
    });
  });
}
