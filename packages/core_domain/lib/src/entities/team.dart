import 'package:equatable/equatable.dart';

import '../errors/domain_errors.dart';
import 'team_member.dart';

const int _maxTeamSize = 6;

/// Aggregate root do time — contém até 6 [TeamMember].
///
/// Todas as mutações retornam um novo [Team] via [Result],
/// garantindo imutabilidade e preservando o histórico de erros.
class Team extends Equatable {
  const Team({
    required this.id,
    required this.name,
    this.members = const [],
  });

  final String id;
  final String name;

  /// Lista imutável de membros (0 a 6).
  final List<TeamMember> members;

  // ---------------------------------------------------------------------------
  // Mutações
  // ---------------------------------------------------------------------------

  /// Adiciona [member] ao time, aplicando Species Clause e Item Clause.
  Result<Team> addMember(TeamMember member) {
    if (members.length >= _maxTeamSize) {
      return Failure(TeamFullError());
    }

    // Species Clause — mesmo dexNumber proibido
    final sameSpecies = members.any(
      (m) => m.species.dexNumber == member.species.dexNumber,
    );
    if (sameSpecies) {
      return Failure(SpeciesClauseViolationError(member.species.name));
    }

    // Item Clause — mesmo item proibido
    final newItem = member.heldItem;
    if (newItem != null) {
      final sameItem = members.any((m) => m.heldItem?.id == newItem.id);
      if (sameItem) {
        return Failure(ItemClauseViolationError(newItem.displayName));
      }
    }

    return Success(
      Team(
        id: id,
        name: name,
        members: List.unmodifiable([...members, member]),
      ),
    );
  }

  /// Remove o membro com o [memberId] informado.
  /// Retorna Success mesmo se o id não existir (idempotente).
  Result<Team> removeMember(String memberId) {
    final updated = members.where((m) => m.id != memberId).toList();
    return Success(
      Team(id: id, name: name, members: List.unmodifiable(updated)),
    );
  }

  // ---------------------------------------------------------------------------
  // Validações passivas (para exibição na UI)
  // ---------------------------------------------------------------------------

  /// True se dois membros seguram o mesmo item.
  bool get hasItemClauseViolation {
    final itemIds =
        members.map((m) => m.heldItem?.id).whereType<String>().toList();
    return itemIds.length != itemIds.toSet().length;
  }

  /// True se dois membros têm o mesmo número na Pokédex.
  bool get hasSpeciesClauseViolation {
    final dexNumbers = members.map((m) => m.species.dexNumber).toList();
    return dexNumbers.length != dexNumbers.toSet().length;
  }

  /// Membros com ao menos um golpe ilegal no learnset.
  List<TeamMember> get illegalMoveMembers =>
      members.where((m) => m.hasIllegalMove).toList();

  /// True se o time não tem nenhuma violação de cláusula ou golpe ilegal.
  bool get isValid =>
      !hasItemClauseViolation &&
      !hasSpeciesClauseViolation &&
      illegalMoveMembers.isEmpty;

  @override
  List<Object?> get props => [id];
}
