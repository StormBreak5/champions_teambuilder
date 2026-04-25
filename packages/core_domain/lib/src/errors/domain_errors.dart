/// Tipo Result simples e hierarquia de erros de domínio.
///
/// Usamos sealed classes nativas do Dart 3 — sem dependência de `dartz`.
library;

// ---------------------------------------------------------------------------
// Result<T>
// ---------------------------------------------------------------------------

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final DomainError error;
}

// ---------------------------------------------------------------------------
// Hierarquia de erros
// ---------------------------------------------------------------------------

sealed class DomainError {
  const DomainError(this.message);
  final String message;

  @override
  String toString() => 'DomainError: $message';
}

final class SpLimitExceededError extends DomainError {
  const SpLimitExceededError(int total)
      : super('Total de SP ($total) excede o limite de 66.');
}

final class InvalidSpValueError extends DomainError {
  const InvalidSpValueError(String stat, int value)
      : super(
          'Valor de SP inválido para $stat: $value. Deve estar entre 0 e 32.',
        );
}

final class SpeciesClauseViolationError extends DomainError {
  const SpeciesClauseViolationError(String speciesName)
      : super('Species Clause: $speciesName já está no time.');
}

final class ItemClauseViolationError extends DomainError {
  const ItemClauseViolationError(String itemName)
      : super(
          'Item Clause: $itemName já está sendo segurado por outro Pokémon.',
        );
}

final class TooManyMovesError extends DomainError {
  const TooManyMovesError()
      : super('Um Pokémon pode ter no máximo 4 golpes.');
}

final class TeamFullError extends DomainError {
  const TeamFullError() : super('O time já tem 6 Pokémon.');
}

final class IllegalMoveError extends DomainError {
  const IllegalMoveError(String moveName, String speciesName)
      : super('$speciesName não pode aprender $moveName legalmente.');
}

final class NetworkError extends DomainError {
  const NetworkError([this.detail = '']) : super('Erro de conexão.');
  final String detail;

  @override
  String toString() =>
      detail.isEmpty ? 'NetworkError' : 'NetworkError: $detail';
}

final class PokemonNotFoundError extends DomainError {
  const PokemonNotFoundError(int dexNumber)
      : super('Pokémon #$dexNumber não encontrado na PokéAPI.');
}

final class StorageError extends DomainError {
  const StorageError(String detail) : super('Erro de armazenamento: $detail');
}
