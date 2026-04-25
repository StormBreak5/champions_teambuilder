/// Os seis atributos de um Pokémon.
enum StatType {
  hp,
  attack,
  defense,
  spAtk,
  spDef,
  speed;

  String get displayName => switch (this) {
        StatType.hp => 'HP',
        StatType.attack => 'Ataque',
        StatType.defense => 'Defesa',
        StatType.spAtk => 'Atq. Esp.',
        StatType.spDef => 'Def. Esp.',
        StatType.speed => 'Velocidade',
      };
}
