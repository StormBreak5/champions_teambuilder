import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:core_domain/core_domain.dart';
import 'package:http/http.dart' as http;

import 'pokeapi_dto.dart';

const _baseUrl = 'https://pokeapi.co/api/v2';
const _timeout = Duration(seconds: 15);

/// Cliente HTTP para a PokéAPI.
///
/// Aceita um [http.Client] injetável — facilita testes com mocks.
class PokeApiClient {
  PokeApiClient({http.Client? httpClient})
      : _client = httpClient ?? http.Client();

  final http.Client _client;

  Future<Result<PokemonDto>> fetchPokemon(int dexNumber) async {
    try {
      final response = await _client
          .get(Uri.parse('$_baseUrl/pokemon/$dexNumber'))
          .timeout(_timeout);

      if (response.statusCode == 404) {
        return Failure(PokemonNotFoundError(dexNumber));
      }
      if (response.statusCode != 200) {
        return Failure(NetworkError('HTTP ${response.statusCode}'));
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return Success(PokemonDto.fromJson(json));
    } on SocketException {
      return const Failure(NetworkError('Sem conexão com a internet.'));
    } on TimeoutException {
      return const Failure(NetworkError('Tempo de conexão esgotado.'));
    }
  }
}
