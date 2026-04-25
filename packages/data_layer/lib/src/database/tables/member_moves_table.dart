import 'package:drift/drift.dart';

@DataClassName('MemberMoveRow')
class MemberMovesTable extends Table {
  TextColumn get id => text()();
  TextColumn get memberId => text()();
  TextColumn get moveId => text()(); // slug PokéAPI
  TextColumn get displayName => text()();
  TextColumn get type => text()();
  TextColumn get category => text()(); // 'physical' | 'special' | 'status'
  IntColumn get pp => integer()();
  IntColumn get power => integer().withDefault(const Constant(0))();
  IntColumn get accuracy => integer().withDefault(const Constant(100))();
  IntColumn get sortOrder => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
