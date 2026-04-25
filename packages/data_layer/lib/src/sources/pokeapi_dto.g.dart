// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokeapi_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonDtoImpl _$$PokemonDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonDtoImpl(
      name: json['name'] as String,
      stats:
          (json['stats'] as List<dynamic>)
              .map((e) => PokemonStatDto.fromJson(e as Map<String, dynamic>))
              .toList(),
      moves:
          (json['moves'] as List<dynamic>)
              .map((e) => PokemonMoveDto.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$$PokemonDtoImplToJson(_$PokemonDtoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'stats': instance.stats,
      'moves': instance.moves,
    };

_$PokemonStatDtoImpl _$$PokemonStatDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonStatDtoImpl(
      baseStat: (json['base_stat'] as num).toInt(),
      stat: StatRefDto.fromJson(json['stat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonStatDtoImplToJson(
  _$PokemonStatDtoImpl instance,
) => <String, dynamic>{'base_stat': instance.baseStat, 'stat': instance.stat};

_$StatRefDtoImpl _$$StatRefDtoImplFromJson(Map<String, dynamic> json) =>
    _$StatRefDtoImpl(name: json['name'] as String);

Map<String, dynamic> _$$StatRefDtoImplToJson(_$StatRefDtoImpl instance) =>
    <String, dynamic>{'name': instance.name};

_$PokemonMoveDtoImpl _$$PokemonMoveDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonMoveDtoImpl(
      move: MoveRefDto.fromJson(json['move'] as Map<String, dynamic>),
      versionGroupDetails:
          (json['version_group_details'] as List<dynamic>)
              .map(
                (e) => MoveVersionDetailDto.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
    );

Map<String, dynamic> _$$PokemonMoveDtoImplToJson(
  _$PokemonMoveDtoImpl instance,
) => <String, dynamic>{
  'move': instance.move,
  'version_group_details': instance.versionGroupDetails,
};

_$MoveRefDtoImpl _$$MoveRefDtoImplFromJson(Map<String, dynamic> json) =>
    _$MoveRefDtoImpl(name: json['name'] as String);

Map<String, dynamic> _$$MoveRefDtoImplToJson(_$MoveRefDtoImpl instance) =>
    <String, dynamic>{'name': instance.name};

_$MoveVersionDetailDtoImpl _$$MoveVersionDetailDtoImplFromJson(
  Map<String, dynamic> json,
) => _$MoveVersionDetailDtoImpl(
  moveLearnMethod: NamedDto.fromJson(
    json['move_learn_method'] as Map<String, dynamic>,
  ),
  versionGroup: NamedDto.fromJson(
    json['version_group'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$$MoveVersionDetailDtoImplToJson(
  _$MoveVersionDetailDtoImpl instance,
) => <String, dynamic>{
  'move_learn_method': instance.moveLearnMethod,
  'version_group': instance.versionGroup,
};

_$NamedDtoImpl _$$NamedDtoImplFromJson(Map<String, dynamic> json) =>
    _$NamedDtoImpl(name: json['name'] as String);

Map<String, dynamic> _$$NamedDtoImplToJson(_$NamedDtoImpl instance) =>
    <String, dynamic>{'name': instance.name};
