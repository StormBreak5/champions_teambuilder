import '../entities/team.dart';
import '../errors/domain_errors.dart';

/// Contrato de persistência de times.
///
/// A implementação concreta vive no `data_layer`.
abstract interface class ITeamRepository {
  Future<List<Team>> getAllTeams();
  Future<Team?> getTeamById(String id);

  /// Salva ou atualiza o time completo (membros + golpes incluídos).
  Future<Result<void>> saveTeam(Team team);

  Future<Result<void>> deleteTeam(String id);
}
