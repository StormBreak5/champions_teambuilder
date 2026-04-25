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

void main() {
  group('SpAllocation.create —', () {
    test('caso válido retorna Success', () {
      final result = SpAllocation.create(hp: 10, attack: 20, speed: 30);
      expect(result, isA<Success<SpAllocation>>());
    });

    test('total exato de 66 é permitido', () {
      // 32 + 32 + 2 = 66
      final result = SpAllocation.create(hp: 32, attack: 32, defense: 2);
      expect(result, isA<Success<SpAllocation>>());
    });

    test('total > 66 retorna SpLimitExceededError', () {
      final result = SpAllocation.create(hp: 32, attack: 32, defense: 3);
      result.when(
        success: (_) => fail('Deveria falhar'),
        failure: (e) => expect(e, isA<SpLimitExceededError>()),
      );
    });

    test('valor negativo retorna InvalidSpValueError', () {
      final result = SpAllocation.create(hp: -1);
      result.when(
        success: (_) => fail('Deveria falhar'),
        failure: (e) => expect(e, isA<InvalidSpValueError>()),
      );
    });

    test('valor > 32 retorna InvalidSpValueError', () {
      final result = SpAllocation.create(attack: 33);
      result.when(
        success: (_) => fail('Deveria falhar'),
        failure: (e) => expect(e, isA<InvalidSpValueError>()),
      );
    });

    test('isAtCap quando total == 66', () {
      final sp = SpAllocation.create(hp: 32, attack: 32, defense: 2)
          .when(success: (s) => s, failure: (_) => throw StateError(''));
      expect(sp.isAtCap, isTrue);
    });

    test('remainingSp calculado corretamente', () {
      final sp = SpAllocation.create(hp: 10)
          .when(success: (s) => s, failure: (_) => throw StateError(''));
      expect(sp.remainingSp, 56);
    });
  });
}
