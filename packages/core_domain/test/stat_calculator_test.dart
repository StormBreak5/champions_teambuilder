import 'package:core_domain/core_domain.dart';
import 'package:test/test.dart';

// Valores calculados manualmente para base=100, IVs=31, nível=50:
//
// HP (SP=0):  floor((200+31+0)*50/100) + 60 = 115 + 60 = 175
// HP (SP=32): floor((200+31+64)*50/100) + 60 = 147 + 60 = 207
//
// Stat neutro (SP=0):  floor((115 + 5) * 1.0) = 120
// Stat neutro (SP=32): floor((147 + 5) * 1.0) = 152
// Stat boosted (SP=0): floor(120 * 1.1) = 132
// Stat reduced (SP=0): floor(120 * 0.9) = 108

void main() {
  const calculator = StatCalculator();

  // Espécie auxiliar com todos os stats base = 100
  const species100 = PokemonSpecies(
    dexNumber: 9999,
    name: 'TestMon',
    baseStats: BaseStats(
      hp: 100,
      attack: 100,
      defense: 100,
      spAtk: 100,
      spDef: 100,
      speed: 100,
    ),
    learnset: [],
  );

  TeamMember makeMember({
    Nature nature = Nature.hardy,
    SpAllocation? sp,
  }) {
    final allocation = sp ?? const SpAllocation();
    // Bypassa a validação de learnset criando diretamente — ok em teste
    return TeamMember.create(
      id: 'test',
      species: species100,
      nature: nature,
      spAllocation: allocation,
      moves: [],
    ).when(
      success: (m) => m,
      failure: (e) => throw StateError('Unexpected error: $e'),
    );
  }

  group('HP —', () {
    test('base=100 SP=0 → 175', () {
      final stats = calculator.calculate(makeMember());
      expect(stats[StatType.hp], 175);
    });

    test('base=100 SP=32 → 207', () {
      final sp = SpAllocation.create(hp: 32).when(
        success: (s) => s,
        failure: (_) => throw StateError(''),
      );
      final stats = calculator.calculate(makeMember(sp: sp));
      expect(stats[StatType.hp], 207);
    });

    test('HP não é afetado por natureza', () {
      final statsAdamant = calculator.calculate(makeMember(nature: Nature.adamant));
      final statsTimid = calculator.calculate(makeMember(nature: Nature.timid));
      expect(statsAdamant[StatType.hp], statsTimid[StatType.hp]);
    });
  });

  group('Stat neutro (Ataque, nature=Hardy) —', () {
    test('base=100 SP=0 → 120', () {
      final stats = calculator.calculate(makeMember());
      expect(stats[StatType.attack], 120);
    });

    test('base=100 SP=32 → 152', () {
      final sp = SpAllocation.create(attack: 32).when(
        success: (s) => s,
        failure: (_) => throw StateError(''),
      );
      final stats = calculator.calculate(makeMember(sp: sp));
      expect(stats[StatType.attack], 152);
    });
  });

  group('Natureza boosted —', () {
    test('Adamant (+Atk) SP=0 → 132', () {
      final stats = calculator.calculate(makeMember(nature: Nature.adamant));
      expect(stats[StatType.attack], 132);
    });
  });

  group('Natureza reduced —', () {
    test('Modest (-Atk) SP=0 → 108', () {
      final stats = calculator.calculate(makeMember(nature: Nature.modest));
      expect(stats[StatType.attack], 108);
    });
  });
}

// Extensão auxiliar para desempacotar Result sem depender de package externo
extension ResultUnpack<T> on Result<T> {
  R when<R>({
    required R Function(T value) success,
    required R Function(DomainError error) failure,
  }) {
    if (this is Success<T>) return success((this as Success<T>).value);
    return failure((this as Failure<T>).error);
  }
}
