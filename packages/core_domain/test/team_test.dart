import 'package:core_domain/core_domain.dart';
import 'package:test/test.dart';

extension ResultUnpack<T> on Result<T> {
  R when<R>({
    required R Function(T value) success,
    required R Function(DomainError error) failure,
  }) {
    if (this is Success<T>) return success((this as Success<T>).value);
    return failure((this as Failure<T>).error);
  }
}

// Helpers de teste
const _lifeOrb = HeldItem(
  id: 'life-orb',
  displayName: 'Life Orb',
  description: 'Aumenta o poder dos golpes em 30%, mas o usuário perde 10% do HP.',
);
const _choiceScarf = HeldItem(
  id: 'choice-scarf',
  displayName: 'Choice Scarf',
  description: 'Aumenta a velocidade em 50%, mas limita o usuário a um golpe.',
);

PokemonSpecies makeSpecies(int dex) => PokemonSpecies(
      dexNumber: dex,
      name: 'Pokémon#$dex',
      baseStats: const BaseStats(
        hp: 80, attack: 80, defense: 80, spAtk: 80, spDef: 80, speed: 80,
      ),
      learnset: const ['tackle'],
    );

TeamMember makeMember({
  required int dex,
  HeldItem? item,
}) {
  return TeamMember.create(
    id: 'member-$dex',
    species: makeSpecies(dex),
    nature: Nature.hardy,
    spAllocation: const SpAllocation(),
    moves: const [],
    heldItem: item,
  ).when(success: (m) => m, failure: (e) => throw StateError('$e'));
}

void main() {
  group('Team.addMember —', () {
    test('adiciona membro válido', () {
      const team = Team(id: 't1', name: 'Time');
      final result = team.addMember(makeMember(dex: 1));
      expect(result, isA<Success<Team>>());
    });

    test('Species Clause — bloqueia dex duplicado', () {
      const team = Team(id: 't1', name: 'Time');
      final member = makeMember(dex: 1);
      final teamWith1 =
          team.addMember(member).when(success: (t) => t, failure: (_) => throw StateError(''));
      final result = teamWith1.addMember(makeMember(dex: 1));
      result.when(
        success: (_) => fail('Deveria falhar pela Species Clause'),
        failure: (e) => expect(e, isA<SpeciesClauseViolationError>()),
      );
    });

    test('Item Clause — bloqueia item duplicado', () {
      const team = Team(id: 't1', name: 'Time');
      final t1 = team
          .addMember(makeMember(dex: 1, item: _lifeOrb))
          .when(success: (t) => t, failure: (_) => throw StateError(''));
      final result = t1.addMember(makeMember(dex: 2, item: _lifeOrb));
      result.when(
        success: (_) => fail('Deveria falhar pela Item Clause'),
        failure: (e) => expect(e, isA<ItemClauseViolationError>()),
      );
    });

    test('Item Clause — itens diferentes são permitidos', () {
      const team = Team(id: 't1', name: 'Time');
      final t1 = team
          .addMember(makeMember(dex: 1, item: _lifeOrb))
          .when(success: (t) => t, failure: (_) => throw StateError(''));
      final result = t1.addMember(makeMember(dex: 2, item: _choiceScarf));
      expect(result, isA<Success<Team>>());
    });

    test('TeamFullError ao adicionar 7º membro', () {
      var team = const Team(id: 't1', name: 'Time');
      for (var i = 1; i <= 6; i++) {
        team = team
            .addMember(makeMember(dex: i))
            .when(success: (t) => t, failure: (_) => throw StateError(''));
      }
      final result = team.addMember(makeMember(dex: 7));
      result.when(
        success: (_) => fail('Deveria falhar com TeamFullError'),
        failure: (e) => expect(e, isA<TeamFullError>()),
      );
    });

    test('isValid — time sem violações', () {
      var team = const Team(id: 't1', name: 'Time');
      team = team
          .addMember(makeMember(dex: 1, item: _lifeOrb))
          .when(success: (t) => t, failure: (_) => throw StateError(''));
      team = team
          .addMember(makeMember(dex: 2, item: _choiceScarf))
          .when(success: (t) => t, failure: (_) => throw StateError(''));
      expect(team.isValid, isTrue);
    });
  });

  group('Team.removeMember —', () {
    test('remove membro existente', () {
      const team = Team(id: 't1', name: 'Time');
      final member = makeMember(dex: 1);
      final teamWith = team
          .addMember(member)
          .when(success: (t) => t, failure: (_) => throw StateError(''));
      final result = teamWith.removeMember(member.id);
      result.when(
        success: (t) => expect(t.members, isEmpty),
        failure: (_) => fail('Não deveria falhar'),
      );
    });
  });
}
