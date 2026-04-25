import 'stat_type.dart';

/// As 25 naturezas do Pokémon.
///
/// Cada natureza boosta um stat em 10% e reduz outro em 10%.
/// Naturezas neutras (boostedStat == null) não alteram nenhum stat.
enum Nature {
  hardy(null, null),
  lonely(StatType.attack, StatType.defense),
  brave(StatType.attack, StatType.speed),
  adamant(StatType.attack, StatType.spAtk),
  naughty(StatType.attack, StatType.spDef),
  bold(StatType.defense, StatType.attack),
  docile(null, null),
  relaxed(StatType.defense, StatType.speed),
  impish(StatType.defense, StatType.spAtk),
  lax(StatType.defense, StatType.spDef),
  timid(StatType.speed, StatType.attack),
  hasty(StatType.speed, StatType.defense),
  serious(null, null),
  jolly(StatType.speed, StatType.spAtk),
  naive(StatType.speed, StatType.spDef),
  modest(StatType.spAtk, StatType.attack),
  mild(StatType.spAtk, StatType.defense),
  quiet(StatType.spAtk, StatType.speed),
  bashful(null, null),
  rash(StatType.spAtk, StatType.spDef),
  calm(StatType.spDef, StatType.attack),
  gentle(StatType.spDef, StatType.defense),
  sassy(StatType.spDef, StatType.speed),
  careful(StatType.spDef, StatType.spAtk),
  quirky(null, null);

  const Nature(this.boostedStat, this.reducedStat);

  final StatType? boostedStat;
  final StatType? reducedStat;

  /// Retorna o multiplicador de natureza para um dado [stat].
  ///
  /// HP nunca é afetado por natureza — sempre retorna 1.0.
  double multiplierFor(StatType stat) {
    if (stat == StatType.hp) return 1.0;
    if (boostedStat == stat) return 1.1;
    if (reducedStat == stat) return 0.9;
    return 1.0;
  }

  bool get isNeutral => boostedStat == null;

  String get displayName {
    final n = name;
    return n[0].toUpperCase() + n.substring(1);
  }
}
