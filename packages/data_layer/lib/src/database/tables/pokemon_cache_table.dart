import 'package:drift/drift.dart';

@DataClassName('PokemonCacheRow')
class PokemonCacheTable extends Table {
  IntColumn get dexNumber => integer()();
  TextColumn get name => text()();

  // Stats base (vindos da PokéAPI)
  IntColumn get baseHp => integer()();
  IntColumn get baseAttack => integer()();
  IntColumn get baseDefense => integer()();
  IntColumn get baseSpAtk => integer()();
  IntColumn get baseSpDef => integer()();
  IntColumn get baseSpeed => integer()();

  /// Learnset filtrado (scarlet-violet, métodos: level-up/machine/egg).
  /// Armazenado como JSON array de slugs: '["flamethrower","earthquake",...]'
  TextColumn get learnsetJson => text()();

  /// Epoch ms — TTL de 7 dias para revalidar contra a PokéAPI.
  IntColumn get cachedAt => integer()();

  @override
  Set<Column> get primaryKey => {dexNumber};
}
