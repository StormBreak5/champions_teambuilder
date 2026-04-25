import 'package:core_domain/core_domain.dart';
import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// Converte entre entidades de domínio e companions Drift para times.
class TeamMapper {
  const TeamMapper();

  Team fromRows({
    required TeamRow teamRow,
    required List<TeamMemberRow> memberRows,
    required Map<int, PokemonSpecies> speciesByDex,
    required Map<String, List<MemberMoveRow>> movesByMemberId,
  }) {
    final members = memberRows.map((row) {
      final spResult = SpAllocation.create(
        hp: row.spHp,
        attack: row.spAttack,
        defense: row.spDefense,
        spAtk: row.spSpAtk,
        spDef: row.spSpDef,
        speed: row.spSpeed,
      );
      final sp = switch (spResult) {
        Success(:final value) => value,
        Failure() => const SpAllocation(),
      };

      final nature = Nature.values.firstWhere(
        (n) => n.name == row.nature,
        orElse: () => Nature.hardy,
      );

      final species = speciesByDex[row.speciesDex] ??
          PokemonSpecies(
            dexNumber: row.speciesDex,
            name: 'Unknown #${row.speciesDex}',
            baseStats: const BaseStats(
              hp: 1,
              attack: 1,
              defense: 1,
              spAtk: 1,
              spDef: 1,
              speed: 1,
            ),
            learnset: const [],
          );

      final moves = (movesByMemberId[row.id] ?? []).map((m) {
        return Move(
          id: m.moveId,
          displayName: m.displayName,
          type: m.type,
          category: MoveCategory.values.firstWhere(
            (c) => c.name == m.category,
            orElse: () => MoveCategory.status,
          ),
          pp: m.pp,
          power: m.power,
          accuracy: m.accuracy,
        );
      }).toList();

      HeldItem? heldItem;
      final itemId = row.heldItemId;
      if (itemId != null) {
        heldItem = HeldItem(
          id: itemId,
          displayName: row.heldItemName ?? '',
          description: row.heldItemDescription ?? '',
        );
      }

      return TeamMember.fromStorage(
        id: row.id,
        species: species,
        nature: nature,
        spAllocation: sp,
        moves: moves,
        heldItem: heldItem,
      );
    }).toList();

    return Team(id: teamRow.id, name: teamRow.name, members: members);
  }

  TeamsTableCompanion toTeamCompanion(Team team) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return TeamsTableCompanion(
      id: Value(team.id),
      name: Value(team.name),
      updatedAt: Value(now),
      createdAt: Value(now),
    );
  }

  List<TeamMembersTableCompanion> toMemberCompanions(Team team) {
    return team.members.asMap().entries.map((entry) {
      final i = entry.key;
      final m = entry.value;
      return TeamMembersTableCompanion(
        id: Value(m.id),
        teamId: Value(team.id),
        speciesDex: Value(m.species.dexNumber),
        nature: Value(m.nature.name),
        spHp: Value(m.spAllocation.hp),
        spAttack: Value(m.spAllocation.attack),
        spDefense: Value(m.spAllocation.defense),
        spSpAtk: Value(m.spAllocation.spAtk),
        spSpDef: Value(m.spAllocation.spDef),
        spSpeed: Value(m.spAllocation.speed),
        heldItemId: Value(m.heldItem?.id),
        heldItemName: Value(m.heldItem?.displayName),
        heldItemDescription: Value(m.heldItem?.description),
        sortOrder: Value(i),
      );
    }).toList();
  }

  Map<String, List<MemberMovesTableCompanion>> toMoveCompanions(Team team) {
    return {
      for (final member in team.members)
        member.id: member.moves.asMap().entries.map((entry) {
          final i = entry.key;
          final move = entry.value;
          return MemberMovesTableCompanion(
            id: Value('${member.id}_slot$i'),
            memberId: Value(member.id),
            moveId: Value(move.id),
            displayName: Value(move.displayName),
            type: Value(move.type),
            category: Value(move.category.name),
            pp: Value(move.pp),
            power: Value(move.power),
            accuracy: Value(move.accuracy),
            sortOrder: Value(i),
          );
        }).toList(),
    };
  }
}
