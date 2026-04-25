import 'package:drift/drift.dart';

@DataClassName('TeamMemberRow')
class TeamMembersTable extends Table {
  TextColumn get id => text()();
  TextColumn get teamId => text()();
  IntColumn get speciesDex => integer()();
  TextColumn get nature => text()();

  // Stat Points por atributo
  IntColumn get spHp => integer().withDefault(const Constant(0))();
  IntColumn get spAttack => integer().withDefault(const Constant(0))();
  IntColumn get spDefense => integer().withDefault(const Constant(0))();
  IntColumn get spSpAtk => integer().withDefault(const Constant(0))();
  IntColumn get spSpDef => integer().withDefault(const Constant(0))();
  IntColumn get spSpeed => integer().withDefault(const Constant(0))();

  // Item segurado — desnormalizado para evitar JOIN na listagem
  TextColumn get heldItemId => text().nullable()();
  TextColumn get heldItemName => text().nullable()();
  TextColumn get heldItemDescription => text().nullable()();

  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
