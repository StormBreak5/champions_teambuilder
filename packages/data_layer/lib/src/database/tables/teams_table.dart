import 'package:drift/drift.dart';

@DataClassName('TeamRow')
class TeamsTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// Estado de sincronização: 'local_only' | 'pending_sync' | 'synced'
  TextColumn get syncStatus =>
      text().withDefault(const Constant('local_only'))();

  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
