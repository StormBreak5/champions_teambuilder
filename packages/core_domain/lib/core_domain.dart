/// core_domain — regras de negócio puras do Champions Team Builder.
///
/// Importe este barrel para acessar toda a API pública do pacote:
/// entidades, value objects, enums, use cases e erros de domínio.
library;

// Errors & Result
export 'src/errors/domain_errors.dart';

// Enums
export 'src/enums/move_category.dart';
export 'src/enums/nature.dart';
export 'src/enums/stat_type.dart';

// Value Objects
export 'src/value_objects/base_stats.dart';
export 'src/value_objects/held_item.dart';
export 'src/value_objects/move.dart';
export 'src/value_objects/sp_allocation.dart';

// Entities
export 'src/entities/pokemon_species.dart';
export 'src/entities/team.dart';
export 'src/entities/team_member.dart';

// Use Cases
export 'src/use_cases/stat_calculator.dart';

// Repository Interfaces
export 'src/repositories/i_team_repository.dart';
export 'src/repositories/i_pokemon_repository.dart';
