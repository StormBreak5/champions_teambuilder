import 'package:freezed_annotation/freezed_annotation.dart';

import '../enums/move_category.dart';

part 'move.freezed.dart';

/// Um golpe que um Pokémon pode usar.
@freezed
class Move with _$Move {
  const factory Move({
    /// Identificador único do golpe (slug da PokéAPI, ex: 'flamethrower').
    required String id,
    required String displayName,

    /// Tipo do golpe (ex: 'fire', 'water', 'normal').
    required String type,
    required MoveCategory category,
    required int pp,
    @Default(0) int power,
    @Default(100) int accuracy,
  }) = _Move;
}
