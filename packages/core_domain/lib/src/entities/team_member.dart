import 'package:equatable/equatable.dart';

import '../enums/nature.dart';
import '../errors/domain_errors.dart';
import '../value_objects/held_item.dart';
import '../value_objects/move.dart';
import '../value_objects/sp_allocation.dart';
import 'pokemon_species.dart';

const int _maxMovesPerMember = 4;

/// Um membro do time: espécie + natureza + SPs + golpes + item.
///
/// Use [TeamMember.create] para garantir as validações de domínio.
class TeamMember extends Equatable {
  const TeamMember._({
    required this.id,
    required this.species,
    required this.nature,
    required this.spAllocation,
    required this.moves,
    this.heldItem,
  });

  /// UUID gerado pelo caller (data_layer ou UI).
  final String id;
  final PokemonSpecies species;
  final Nature nature;
  final SpAllocation spAllocation;

  /// Lista imutável de golpes (máx 4).
  final List<Move> moves;

  /// Item segurado — pode ser nulo.
  final HeldItem? heldItem;

  /// Construtor validado.
  ///
  /// Retorna [Failure] se:
  /// - [moves] tiver mais de 4 itens.
  /// - Algum move não estiver no learnset da espécie.
  static Result<TeamMember> create({
    required String id,
    required PokemonSpecies species,
    required Nature nature,
    required SpAllocation spAllocation,
    required List<Move> moves,
    HeldItem? heldItem,
  }) {
    if (moves.length > _maxMovesPerMember) {
      return Failure(TooManyMovesError());
    }

    for (final move in moves) {
      if (!species.canLearn(move.id)) {
        return Failure(IllegalMoveError(move.displayName, species.name));
      }
    }

    return Success(
      TeamMember._(
        id: id,
        species: species,
        nature: nature,
        spAllocation: spAllocation,
        moves: List.unmodifiable(moves),
        heldItem: heldItem,
      ),
    );
  }

  /// Reconstrói um membro a partir do armazenamento local.
  ///
  /// **Não valida o learnset** — um golpe previamente legal pode ter sido
  /// removido após um patch do Champions. O getter [hasIllegalMove] sinaliza
  /// isso na UI sem impedir o carregamento do time salvo.
  factory TeamMember.fromStorage({
    required String id,
    required PokemonSpecies species,
    required Nature nature,
    required SpAllocation spAllocation,
    required List<Move> moves,
    HeldItem? heldItem,
  }) {
    return TeamMember._(
      id: id,
      species: species,
      nature: nature,
      spAllocation: spAllocation,
      moves: List.unmodifiable(moves.take(_maxMovesPerMember).toList()),
      heldItem: heldItem,
    );
  }

  /// True se algum golpe da lista não estiver no learnset legal da espécie.
  bool get hasIllegalMove =>
      moves.any((move) => !species.canLearn(move.id));

  /// Retorna uma cópia com os campos informados substituídos.
  ///
  /// Use [clearItem] para remover o item sem precisar passar null explicitamente.
  TeamMember copyWith({
    Nature? nature,
    SpAllocation? spAllocation,
    List<Move>? moves,
    HeldItem? heldItem,
    bool clearItem = false,
  }) {
    return TeamMember._(
      id: id,
      species: species,
      nature: nature ?? this.nature,
      spAllocation: spAllocation ?? this.spAllocation,
      moves: moves != null ? List.unmodifiable(moves) : this.moves,
      heldItem: clearItem ? null : (heldItem ?? this.heldItem),
    );
  }

  @override
  List<Object?> get props => [id];
}
