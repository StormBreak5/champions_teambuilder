import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'daos/pokemon_cache_dao.dart';
import 'daos/team_dao.dart';
import 'tables/member_moves_table.dart';
import 'tables/pokemon_cache_table.dart';
import 'tables/team_members_table.dart';
import 'tables/teams_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [TeamsTable, TeamMembersTable, MemberMovesTable, PokemonCacheTable],
  daos: [TeamDao, PokemonCacheDao],
)
class AppDatabase extends _$AppDatabase {
  /// Construtor principal — usa arquivo em disco.
  AppDatabase() : super(_openConnection());

  /// Construtor para testes — usa banco em memória.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}

QueryExecutor _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'champions_teambuilder.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
