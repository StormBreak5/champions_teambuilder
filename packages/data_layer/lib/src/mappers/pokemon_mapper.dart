import 'dart:convert';

import 'package:core_domain/core_domain.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../sources/pokeapi_dto.dart';

const _targetVersionGroup = 'scarlet-violet';
const _legalMethods = {'level-up', 'machine', 'egg'};

/// Converte dados entre PokéAPI DTOs, linhas do cache Drift e entidades de domínio.
class PokemonMapper {
  const PokemonMapper();

  /// PokéAPI DTO → entidade de domínio.
  PokemonSpecies fromDto(PokemonDto dto, int dexNumber) {
    final learnset = dto.moves
        .where(
          (m) => m.versionGroupDetails.any(
            (d) =>
                d.versionGroup.name == _targetVersionGroup &&
                _legalMethods.contains(d.moveLearnMethod.name),
          ),
        )
        .map((m) => m.move.name)
        .toList();

    return PokemonSpecies(
      dexNumber: dexNumber,
      name: dto.name,
      baseStats: _parseStats(dto.stats),
      learnset: learnset,
    );
  }

  /// Linha do cache Drift → entidade de domínio.
  PokemonSpecies fromCacheRow(PokemonCacheRow row) {
    final learnset =
        (jsonDecode(row.learnsetJson) as List<dynamic>).cast<String>();

    return PokemonSpecies(
      dexNumber: row.dexNumber,
      name: row.name,
      baseStats: BaseStats(
        hp: row.baseHp,
        attack: row.baseAttack,
        defense: row.baseDefense,
        spAtk: row.baseSpAtk,
        spDef: row.baseSpDef,
        speed: row.baseSpeed,
      ),
      learnset: learnset,
    );
  }

  /// Entidade de domínio → companion para upsert no cache Drift.
  PokemonCacheTableCompanion toCacheCompanion(PokemonSpecies species) {
    return PokemonCacheTableCompanion.insert(
      dexNumber: Value(species.dexNumber),
      name: species.name,
      baseHp: species.baseStats.hp,
      baseAttack: species.baseStats.attack,
      baseDefense: species.baseStats.defense,
      baseSpAtk: species.baseStats.spAtk,
      baseSpDef: species.baseStats.spDef,
      baseSpeed: species.baseStats.speed,
      learnsetJson: jsonEncode(species.learnset),
      cachedAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  BaseStats _parseStats(List<PokemonStatDto> stats) {
    var hp = 0, attack = 0, defense = 0, spAtk = 0, spDef = 0, speed = 0;
    for (final s in stats) {
      switch (s.stat.name) {
        case 'hp':
          hp = s.baseStat;
        case 'attack':
          attack = s.baseStat;
        case 'defense':
          defense = s.baseStat;
        case 'special-attack':
          spAtk = s.baseStat;
        case 'special-defense':
          spDef = s.baseStat;
        case 'speed':
          speed = s.baseStat;
      }
    }
    return BaseStats(
      hp: hp,
      attack: attack,
      defense: defense,
      spAtk: spAtk,
      spDef: spDef,
      speed: speed,
    );
  }
}
