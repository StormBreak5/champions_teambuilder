import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/stat_type.dart';
import '../errors/domain_errors.dart';

part 'sp_allocation.freezed.dart';

const int _maxSpPerStat = 32;
const int _maxTotalSp = 66;

/// Distribuição de Stat Points (SPs) de um Pokémon nos 6 atributos.
///
/// Regras:
/// - Cada atributo aceita de 0 a 32 SP.
/// - O total não pode exceder 66 SP.
///
/// Use [SpAllocation.create] como único ponto de entrada validado.
/// O construtor factory gerado pelo freezed existe para uso interno
/// (ex: deserialização). Prefira sempre [SpAllocation.create].
@freezed
class SpAllocation with _$SpAllocation {
  const SpAllocation._();

  const factory SpAllocation({
    @Default(0) int hp,
    @Default(0) int attack,
    @Default(0) int defense,
    @Default(0) int spAtk,
    @Default(0) int spDef,
    @Default(0) int speed,
  }) = _SpAllocation;

  /// Construtor validado — retorna [Failure] se alguma regra for violada.
  static Result<SpAllocation> create({
    int hp = 0,
    int attack = 0,
    int defense = 0,
    int spAtk = 0,
    int spDef = 0,
    int speed = 0,
  }) {
    final entries = {
      'hp': hp,
      'attack': attack,
      'defense': defense,
      'spAtk': spAtk,
      'spDef': spDef,
      'speed': speed,
    };

    for (final entry in entries.entries) {
      if (entry.value < 0 || entry.value > _maxSpPerStat) {
        return Failure(InvalidSpValueError(entry.key, entry.value));
      }
    }

    final total = hp + attack + defense + spAtk + spDef + speed;
    if (total > _maxTotalSp) {
      return Failure(SpLimitExceededError(total));
    }

    return Success(
      SpAllocation(
        hp: hp,
        attack: attack,
        defense: defense,
        spAtk: spAtk,
        spDef: spDef,
        speed: speed,
      ),
    );
  }

  int get total => hp + attack + defense + spAtk + spDef + speed;
  bool get isAtCap => total >= _maxTotalSp;
  int get remainingSp => _maxTotalSp - total;

  /// Retorna os SPs alocados para o [type] informado.
  int statFor(StatType type) => switch (type) {
        StatType.hp => hp,
        StatType.attack => attack,
        StatType.defense => defense,
        StatType.spAtk => spAtk,
        StatType.spDef => spDef,
        StatType.speed => speed,
      };
}
