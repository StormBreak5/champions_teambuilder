import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/member_moves_table.dart';
import '../tables/team_members_table.dart';
import '../tables/teams_table.dart';

part 'team_dao.g.dart';

@DriftAccessor(tables: [TeamsTable, TeamMembersTable, MemberMovesTable])
class TeamDao extends DatabaseAccessor<AppDatabase> with _$TeamDaoMixin {
  TeamDao(super.db);

  Future<List<TeamRow>> getAllTeams() => select(teamsTable).get();

  Future<TeamRow?> getTeamById(String id) =>
      (select(teamsTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<TeamMemberRow>> getMembersForTeam(String teamId) =>
      (select(teamMembersTable)
            ..where((m) => m.teamId.equals(teamId))
            ..orderBy([(m) => OrderingTerm.asc(m.sortOrder)]))
          .get();

  Future<List<MemberMoveRow>> getMovesForMember(String memberId) =>
      (select(memberMovesTable)
            ..where((m) => m.memberId.equals(memberId))
            ..orderBy([(m) => OrderingTerm.asc(m.sortOrder)]))
          .get();

  /// Salva o time em transação: apaga membros+golpes antigos, insere novos.
  Future<void> saveTeam(
    TeamsTableCompanion teamComp,
    List<TeamMembersTableCompanion> memberComps,
    Map<String, List<MemberMovesTableCompanion>> movesByMemberId,
  ) =>
      transaction(() async {
        await into(teamsTable).insertOnConflictUpdate(teamComp);

        // Remove membros e golpes anteriores do time
        final oldMemberIds = await (select(teamMembersTable)
              ..where((m) => m.teamId.equals(teamComp.id.value)))
            .map((m) => m.id)
            .get();

        for (final memberId in oldMemberIds) {
          await (delete(memberMovesTable)
                ..where((m) => m.memberId.equals(memberId)))
              .go();
        }
        await (delete(teamMembersTable)
              ..where((m) => m.teamId.equals(teamComp.id.value)))
            .go();

        // Insere membros e golpes atuais
        for (final memberComp in memberComps) {
          await into(teamMembersTable).insert(memberComp);
          final moves = movesByMemberId[memberComp.id.value] ?? [];
          for (final moveComp in moves) {
            await into(memberMovesTable).insert(moveComp);
          }
        }
      });

  Future<void> deleteTeam(String id) => transaction(() async {
        final memberIds = await (select(teamMembersTable)
              ..where((m) => m.teamId.equals(id)))
            .map((m) => m.id)
            .get();

        for (final memberId in memberIds) {
          await (delete(memberMovesTable)
                ..where((m) => m.memberId.equals(memberId)))
              .go();
        }
        await (delete(teamMembersTable)..where((m) => m.teamId.equals(id)))
            .go();
        await (delete(teamsTable)..where((t) => t.id.equals(id))).go();
      });
}
