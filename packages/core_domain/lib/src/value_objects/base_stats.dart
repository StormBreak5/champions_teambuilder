import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/stat_type.dart';

part 'base_stats.freezed.dart';

/// Stats base de uma espécie de Pokémon — imutáveis, vindos da PokéAPI.
@freezed
class BaseStats with _$BaseStats {
  const BaseStats._();

  const factory BaseStats({
    required int hp,
    required int attack,
    required int defense,
    required int spAtk,
    required int spDef,
    required int speed,
  }) = _BaseStats;

  /// Retorna o stat base para o [type] informado.
  int statFor(StatType type) => switch (type) {
        StatType.hp => hp,
        StatType.attack => attack,
        StatType.defense => defense,
        StatType.spAtk => spAtk,
        StatType.spDef => spDef,
        StatType.speed => speed,
      };
}
