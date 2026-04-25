import 'dart:convert';
import 'package:core_domain/core_domain.dart';
import 'package:data_layer/src/sources/pokeapi_client.dart';
import 'package:data_layer/src/sources/pokeapi_dto.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_test/flutter_test.dart';

// Helper para desempacotar o Result nativo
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
  group('PokeApiClient —', () {
    test('Retorna PokemonDto em caso de HTTP 200', () async {
      // JSON simplificado (mock) da PokéAPI para o Charizard (dex=6)
      final mockJson = {
        'name': 'charizard',
        'stats': [
          {'base_stat': 78, 'stat': {'name': 'hp'}},
          {'base_stat': 84, 'stat': {'name': 'attack'}},
          {'base_stat': 78, 'stat': {'name': 'defense'}},
          {'base_stat': 109, 'stat': {'name': 'special-attack'}},
          {'base_stat': 85, 'stat': {'name': 'special-defense'}},
          {'base_stat': 100, 'stat': {'name': 'speed'}},
        ],
        'moves': [
          {
            'move': {'name': 'flamethrower'},
            'version_group_details': [
              {
                'move_learn_method': {'name': 'level-up'},
                'version_group': {'name': 'scarlet-violet'}
              }
            ]
          }
        ]
      };

      final mockClient = MockClient((request) async {
        return http.Response(jsonEncode(mockJson), 200);
      });

      final client = PokeApiClient(httpClient: mockClient);
      final result = await client.fetchPokemon(6);

      result.when(
        success: (dto) {
          expect(dto.name, 'charizard');
          expect(dto.stats.length, 6);
          expect(dto.moves.length, 1);
        },
        failure: (e) => fail('Deveria ser Success. Erro: $e'),
      );
    });

    test('Retorna PokemonNotFoundError em caso de HTTP 404', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Not Found', 404);
      });

      final client = PokeApiClient(httpClient: mockClient);
      final result = await client.fetchPokemon(9999);

      result.when(
        success: (_) => fail('Deveria falhar'),
        failure: (e) => expect(e, isA<PokemonNotFoundError>()),
      );
    });

    test('Retorna NetworkError para outros códigos HTTP', () async {
      final mockClient = MockClient((request) async {
        return http.Response('Server Error', 500);
      });

      final client = PokeApiClient(httpClient: mockClient);
      final result = await client.fetchPokemon(1);

      result.when(
        success: (_) => fail('Deveria falhar'),
        failure: (e) {
          expect(e, isA<NetworkError>());
          expect(e.toString(), contains('HTTP 500'));
        },
      );
    });
  });
}
