import '../entities/team_member.dart';
import '../enums/stat_type.dart';

/// Calcula os atributos finais de um [TeamMember] no Nível 50.
///
/// Regras fixas (AGENTS.md):
/// - Nível: 50
/// - IVs: 31 em todos os atributos
/// - 1 SP = 8 EVs originais → floor(EV / 4) = SP × 2
///
/// Fórmula HP (nível 50):
///   `floor((2 × base + 31 + SP×2) × 50 / 100) + 50 + 10`
///
/// Fórmula outros stats (nível 50):
///   `floor( (floor((2 × base + 31 + SP×2) × 50 / 100) + 5) × natureza )`
///
/// Esta classe é stateless e pode ser usada como singleton ou const.
class StatCalculator {
  const StatCalculator();

  static const int _level = 50;
  static const int _ivs = 31;

  /// Retorna um mapa com os 6 stats calculados para o [member].
  Map<StatType, int> calculate(TeamMember member) {
    final base = member.species.baseStats;
    final sp = member.spAllocation;
    final nature = member.nature;

    return {
      StatType.hp: _hp(base.hp, sp.hp),
      StatType.attack: _stat(
        base.attack,
        sp.attack,
        nature.multiplierFor(StatType.attack),
      ),
      StatType.defense: _stat(
        base.defense,
        sp.defense,
        nature.multiplierFor(StatType.defense),
      ),
      StatType.spAtk: _stat(
        base.spAtk,
        sp.spAtk,
        nature.multiplierFor(StatType.spAtk),
      ),
      StatType.spDef: _stat(
        base.spDef,
        sp.spDef,
        nature.multiplierFor(StatType.spDef),
      ),
      StatType.speed: _stat(
        base.speed,
        sp.speed,
        nature.multiplierFor(StatType.speed),
      ),
    };
  }

  /// HP: floor((2×base + 31 + SP×2) × 50 / 100) + 50 + 10
  int _hp(int base, int sp) =>
      (2 * base + _ivs + sp * 2) * _level ~/ 100 + _level + 10;

  /// Outros stats: floor((inner + 5) × natureza)  onde inner = floor((2×base + 31 + SP×2) × 50 / 100)
  int _stat(int base, int sp, double natureMultiplier) {
    final inner = (2 * base + _ivs + sp * 2) * _level ~/ 100 + 5;
    return (inner * natureMultiplier).floor();
  }
}
