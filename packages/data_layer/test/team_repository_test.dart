import 'package:core_domain/core_domain.dart';
import 'package:data_layer/src/database/app_database.dart';
import 'package:data_layer/src/mappers/team_mapper.dart';
import 'package:data_layer/src/repositories/team_repository_impl.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

extension ResultUnpack<T> on Result<T> {
  R when<R>({
    required R Function(T value) success,
    required R Function(DomainError error) failure,
  }) {
    if (this is Success<T>) return success((this as Success<T>).value);
    return failure((this as Failure<T>).error);
  }
}

void main() {
  late AppDatabase db;
  late TeamRepositoryImpl repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = TeamRepositoryImpl(db, const TeamMapper());
  });

  tearDown(() async {
    await db.close();
  });

  // Helper
  Team createTestTeam(String id) {
    var team = Team(id: id, name: 'Test Team $id');

    final sp = SpAllocation.create(hp: 32, attack: 32, defense: 2).when(
      success: (s) => s,
      failure: (_) => const SpAllocation(),
    );

    final member = TeamMember.create(
      id: '${id}_m1',
      species: const PokemonSpecies(
        dexNumber: 1,
        name: 'Bulbasaur',
        baseStats: BaseStats(
          hp: 45, attack: 49, defense: 49, spAtk: 65, spDef: 65, speed: 45,
        ),
        learnset: ['tackle', 'growl'], // simulando learnset
      ),
      nature: Nature.modest,
      spAllocation: sp,
      moves: const [
        Move(
          id: 'tackle',
          displayName: 'Tackle',
          type: 'normal',
          category: MoveCategory.physical,
          pp: 35,
          power: 40,
        )
      ],
      heldItem: const HeldItem(
        id: 'leftovers',
        displayName: 'Leftovers',
        description: 'Heals 1/16 HP each turn.',
      ),
    ).when(success: (m) => m, failure: (e) => throw StateError('$e'));

    return team
        .addMember(member)
        .when(success: (t) => t, failure: (e) => throw StateError('$e'));
  }

  group('TeamRepositoryImpl —', () {
    test('Salva e recupera um time complexo', () async {
      final originalTeam = createTestTeam('t1');

      // 1. Salva
      final saveRes = await repository.saveTeam(originalTeam);
      expect(saveRes, isA<Success<void>>());

      // 2. Recupera
      final loadedTeam = await repository.getTeamById('t1');
      expect(loadedTeam, isNotNull);
      expect(loadedTeam!.id, 't1');
      expect(loadedTeam.name, 'Test Team t1');
      expect(loadedTeam.members.length, 1);

      final loadedMember = loadedTeam.members.first;
      expect(loadedMember.species.dexNumber, 1);
      expect(loadedMember.nature, Nature.modest);
      expect(loadedMember.spAllocation.hp, 32);
      expect(loadedMember.moves.length, 1);
      expect(loadedMember.moves.first.id, 'tackle');
      expect(loadedMember.heldItem?.id, 'leftovers');
    });

    test('getAllTeams retorna todos os times salvos', () async {
      await repository.saveTeam(createTestTeam('t1'));
      await repository.saveTeam(createTestTeam('t2'));

      final teams = await repository.getAllTeams();
      expect(teams.length, 2);
    });

    test('deleteTeam remove time e dependências', () async {
      await repository.saveTeam(createTestTeam('t1'));
      expect(await repository.getTeamById('t1'), isNotNull);

      await repository.deleteTeam('t1');
      expect(await repository.getTeamById('t1'), isNull);

      // Garante que a transação limpou as tabelas dependentes
      final membersInDb = await db.select(db.teamMembersTable).get();
      expect(membersInDb, isEmpty);
      final movesInDb = await db.select(db.memberMovesTable).get();
      expect(movesInDb, isEmpty);
    });
  });
}
