import 'package:core_domain/core_domain.dart';

import '../database/app_database.dart';
import '../mappers/team_mapper.dart';

class TeamRepositoryImpl implements ITeamRepository {
  const TeamRepositoryImpl(this._db, this._mapper);

  final AppDatabase _db;
  final TeamMapper _mapper;

  @override
  Future<List<Team>> getAllTeams() async {
    final teamRows = await _db.teamDao.getAllTeams();
    final teams = <Team>[];

    for (final teamRow in teamRows) {
      final team = await _loadFullTeam(teamRow);
      if (team != null) teams.add(team);
    }
    return teams;
  }

  @override
  Future<Team?> getTeamById(String id) async {
    final teamRow = await _db.teamDao.getTeamById(id);
    if (teamRow == null) return null;
    return _loadFullTeam(teamRow);
  }

  @override
  Future<Result<void>> saveTeam(Team team) async {
    try {
      final teamComp = _mapper.toTeamCompanion(team);
      final memberComps = _mapper.toMemberCompanions(team);
      final moveComps = _mapper.toMoveCompanions(team);
      await _db.teamDao.saveTeam(teamComp, memberComps, moveComps);
      return const Success(null);
    } catch (e) {
      return Failure(StorageError(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteTeam(String id) async {
    try {
      await _db.teamDao.deleteTeam(id);
      return const Success(null);
    } catch (e) {
      return Failure(StorageError(e.toString()));
    }
  }

  Future<Team?> _loadFullTeam(TeamRow teamRow) async {
    final memberRows = await _db.teamDao.getMembersForTeam(teamRow.id);
    final movesByMemberId = <String, List<MemberMoveRow>>{};

    for (final member in memberRows) {
      movesByMemberId[member.id] =
          await _db.teamDao.getMovesForMember(member.id);
    }

    // Neste estágio, species vem do cache — se não existir no cache,
    // retorna um placeholder para não bloquear o carregamento do time.
    final speciesByDex = <int, PokemonSpecies>{};
    final cachedSpecies = await Future.wait(
      memberRows.map((m) => _db.pokemonCacheDao.getCached(m.speciesDex)),
    );
    for (var i = 0; i < memberRows.length; i++) {
      final cached = cachedSpecies[i];
      if (cached != null) {
        // Simple inline conversion to avoid circular dependency on PokemonMapper here
        speciesByDex[memberRows[i].speciesDex] = PokemonSpecies(
          dexNumber: cached.dexNumber,
          name: cached.name,
          baseStats: BaseStats(
            hp: cached.baseHp,
            attack: cached.baseAttack,
            defense: cached.baseDefense,
            spAtk: cached.baseSpAtk,
            spDef: cached.baseSpDef,
            speed: cached.baseSpeed,
          ),
          learnset: [],
        );
      }
    }

    return _mapper.fromRows(
      teamRow: teamRow,
      memberRows: memberRows,
      speciesByDex: speciesByDex,
      movesByMemberId: movesByMemberId,
    );
  }
}
