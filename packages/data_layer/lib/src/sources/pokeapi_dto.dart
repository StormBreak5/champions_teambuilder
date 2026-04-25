// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokeapi_dto.freezed.dart';
part 'pokeapi_dto.g.dart';

@freezed
class PokemonDto with _$PokemonDto {
  const factory PokemonDto({
    required String name,
    required List<PokemonStatDto> stats,
    required List<PokemonMoveDto> moves,
  }) = _PokemonDto;

  factory PokemonDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonDtoFromJson(json);
}

@freezed
class PokemonStatDto with _$PokemonStatDto {
  const factory PokemonStatDto({
    @JsonKey(name: 'base_stat') required int baseStat,
    required StatRefDto stat,
  }) = _PokemonStatDto;

  factory PokemonStatDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonStatDtoFromJson(json);
}

@freezed
class StatRefDto with _$StatRefDto {
  const factory StatRefDto({required String name}) = _StatRefDto;

  factory StatRefDto.fromJson(Map<String, dynamic> json) =>
      _$StatRefDtoFromJson(json);
}

@freezed
class PokemonMoveDto with _$PokemonMoveDto {
  const factory PokemonMoveDto({
    required MoveRefDto move,
    @JsonKey(name: 'version_group_details')
    required List<MoveVersionDetailDto> versionGroupDetails,
  }) = _PokemonMoveDto;

  factory PokemonMoveDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonMoveDtoFromJson(json);
}

@freezed
class MoveRefDto with _$MoveRefDto {
  const factory MoveRefDto({required String name}) = _MoveRefDto;

  factory MoveRefDto.fromJson(Map<String, dynamic> json) =>
      _$MoveRefDtoFromJson(json);
}

@freezed
class MoveVersionDetailDto with _$MoveVersionDetailDto {
  const factory MoveVersionDetailDto({
    @JsonKey(name: 'move_learn_method') required NamedDto moveLearnMethod,
    @JsonKey(name: 'version_group') required NamedDto versionGroup,
  }) = _MoveVersionDetailDto;

  factory MoveVersionDetailDto.fromJson(Map<String, dynamic> json) =>
      _$MoveVersionDetailDtoFromJson(json);
}

@freezed
class NamedDto with _$NamedDto {
  const factory NamedDto({required String name}) = _NamedDto;

  factory NamedDto.fromJson(Map<String, dynamic> json) =>
      _$NamedDtoFromJson(json);
}
