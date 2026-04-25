// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokeapi_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PokemonDto _$PokemonDtoFromJson(Map<String, dynamic> json) {
  return _PokemonDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonDto {
  String get name => throw _privateConstructorUsedError;
  List<PokemonStatDto> get stats => throw _privateConstructorUsedError;
  List<PokemonMoveDto> get moves => throw _privateConstructorUsedError;

  /// Serializes this PokemonDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonDtoCopyWith<PokemonDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDtoCopyWith<$Res> {
  factory $PokemonDtoCopyWith(
    PokemonDto value,
    $Res Function(PokemonDto) then,
  ) = _$PokemonDtoCopyWithImpl<$Res, PokemonDto>;
  @useResult
  $Res call({
    String name,
    List<PokemonStatDto> stats,
    List<PokemonMoveDto> moves,
  });
}

/// @nodoc
class _$PokemonDtoCopyWithImpl<$Res, $Val extends PokemonDto>
    implements $PokemonDtoCopyWith<$Res> {
  _$PokemonDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? stats = null, Object? moves = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            stats:
                null == stats
                    ? _value.stats
                    : stats // ignore: cast_nullable_to_non_nullable
                        as List<PokemonStatDto>,
            moves:
                null == moves
                    ? _value.moves
                    : moves // ignore: cast_nullable_to_non_nullable
                        as List<PokemonMoveDto>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonDtoImplCopyWith<$Res>
    implements $PokemonDtoCopyWith<$Res> {
  factory _$$PokemonDtoImplCopyWith(
    _$PokemonDtoImpl value,
    $Res Function(_$PokemonDtoImpl) then,
  ) = __$$PokemonDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    List<PokemonStatDto> stats,
    List<PokemonMoveDto> moves,
  });
}

/// @nodoc
class __$$PokemonDtoImplCopyWithImpl<$Res>
    extends _$PokemonDtoCopyWithImpl<$Res, _$PokemonDtoImpl>
    implements _$$PokemonDtoImplCopyWith<$Res> {
  __$$PokemonDtoImplCopyWithImpl(
    _$PokemonDtoImpl _value,
    $Res Function(_$PokemonDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? stats = null, Object? moves = null}) {
    return _then(
      _$PokemonDtoImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        stats:
            null == stats
                ? _value._stats
                : stats // ignore: cast_nullable_to_non_nullable
                    as List<PokemonStatDto>,
        moves:
            null == moves
                ? _value._moves
                : moves // ignore: cast_nullable_to_non_nullable
                    as List<PokemonMoveDto>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDtoImpl implements _PokemonDto {
  const _$PokemonDtoImpl({
    required this.name,
    required final List<PokemonStatDto> stats,
    required final List<PokemonMoveDto> moves,
  }) : _stats = stats,
       _moves = moves;

  factory _$PokemonDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDtoImplFromJson(json);

  @override
  final String name;
  final List<PokemonStatDto> _stats;
  @override
  List<PokemonStatDto> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  final List<PokemonMoveDto> _moves;
  @override
  List<PokemonMoveDto> get moves {
    if (_moves is EqualUnmodifiableListView) return _moves;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_moves);
  }

  @override
  String toString() {
    return 'PokemonDto(name: $name, stats: $stats, moves: $moves)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other._stats, _stats) &&
            const DeepCollectionEquality().equals(other._moves, _moves));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    const DeepCollectionEquality().hash(_stats),
    const DeepCollectionEquality().hash(_moves),
  );

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDtoImplCopyWith<_$PokemonDtoImpl> get copyWith =>
      __$$PokemonDtoImplCopyWithImpl<_$PokemonDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDtoImplToJson(this);
  }
}

abstract class _PokemonDto implements PokemonDto {
  const factory _PokemonDto({
    required final String name,
    required final List<PokemonStatDto> stats,
    required final List<PokemonMoveDto> moves,
  }) = _$PokemonDtoImpl;

  factory _PokemonDto.fromJson(Map<String, dynamic> json) =
      _$PokemonDtoImpl.fromJson;

  @override
  String get name;
  @override
  List<PokemonStatDto> get stats;
  @override
  List<PokemonMoveDto> get moves;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonDtoImplCopyWith<_$PokemonDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonStatDto _$PokemonStatDtoFromJson(Map<String, dynamic> json) {
  return _PokemonStatDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonStatDto {
  @JsonKey(name: 'base_stat')
  int get baseStat => throw _privateConstructorUsedError;
  StatRefDto get stat => throw _privateConstructorUsedError;

  /// Serializes this PokemonStatDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonStatDtoCopyWith<PokemonStatDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonStatDtoCopyWith<$Res> {
  factory $PokemonStatDtoCopyWith(
    PokemonStatDto value,
    $Res Function(PokemonStatDto) then,
  ) = _$PokemonStatDtoCopyWithImpl<$Res, PokemonStatDto>;
  @useResult
  $Res call({@JsonKey(name: 'base_stat') int baseStat, StatRefDto stat});

  $StatRefDtoCopyWith<$Res> get stat;
}

/// @nodoc
class _$PokemonStatDtoCopyWithImpl<$Res, $Val extends PokemonStatDto>
    implements $PokemonStatDtoCopyWith<$Res> {
  _$PokemonStatDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? baseStat = null, Object? stat = null}) {
    return _then(
      _value.copyWith(
            baseStat:
                null == baseStat
                    ? _value.baseStat
                    : baseStat // ignore: cast_nullable_to_non_nullable
                        as int,
            stat:
                null == stat
                    ? _value.stat
                    : stat // ignore: cast_nullable_to_non_nullable
                        as StatRefDto,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatRefDtoCopyWith<$Res> get stat {
    return $StatRefDtoCopyWith<$Res>(_value.stat, (value) {
      return _then(_value.copyWith(stat: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonStatDtoImplCopyWith<$Res>
    implements $PokemonStatDtoCopyWith<$Res> {
  factory _$$PokemonStatDtoImplCopyWith(
    _$PokemonStatDtoImpl value,
    $Res Function(_$PokemonStatDtoImpl) then,
  ) = __$$PokemonStatDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'base_stat') int baseStat, StatRefDto stat});

  @override
  $StatRefDtoCopyWith<$Res> get stat;
}

/// @nodoc
class __$$PokemonStatDtoImplCopyWithImpl<$Res>
    extends _$PokemonStatDtoCopyWithImpl<$Res, _$PokemonStatDtoImpl>
    implements _$$PokemonStatDtoImplCopyWith<$Res> {
  __$$PokemonStatDtoImplCopyWithImpl(
    _$PokemonStatDtoImpl _value,
    $Res Function(_$PokemonStatDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? baseStat = null, Object? stat = null}) {
    return _then(
      _$PokemonStatDtoImpl(
        baseStat:
            null == baseStat
                ? _value.baseStat
                : baseStat // ignore: cast_nullable_to_non_nullable
                    as int,
        stat:
            null == stat
                ? _value.stat
                : stat // ignore: cast_nullable_to_non_nullable
                    as StatRefDto,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonStatDtoImpl implements _PokemonStatDto {
  const _$PokemonStatDtoImpl({
    @JsonKey(name: 'base_stat') required this.baseStat,
    required this.stat,
  });

  factory _$PokemonStatDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonStatDtoImplFromJson(json);

  @override
  @JsonKey(name: 'base_stat')
  final int baseStat;
  @override
  final StatRefDto stat;

  @override
  String toString() {
    return 'PokemonStatDto(baseStat: $baseStat, stat: $stat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonStatDtoImpl &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.stat, stat) || other.stat == stat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, baseStat, stat);

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonStatDtoImplCopyWith<_$PokemonStatDtoImpl> get copyWith =>
      __$$PokemonStatDtoImplCopyWithImpl<_$PokemonStatDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonStatDtoImplToJson(this);
  }
}

abstract class _PokemonStatDto implements PokemonStatDto {
  const factory _PokemonStatDto({
    @JsonKey(name: 'base_stat') required final int baseStat,
    required final StatRefDto stat,
  }) = _$PokemonStatDtoImpl;

  factory _PokemonStatDto.fromJson(Map<String, dynamic> json) =
      _$PokemonStatDtoImpl.fromJson;

  @override
  @JsonKey(name: 'base_stat')
  int get baseStat;
  @override
  StatRefDto get stat;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonStatDtoImplCopyWith<_$PokemonStatDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StatRefDto _$StatRefDtoFromJson(Map<String, dynamic> json) {
  return _StatRefDto.fromJson(json);
}

/// @nodoc
mixin _$StatRefDto {
  String get name => throw _privateConstructorUsedError;

  /// Serializes this StatRefDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatRefDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatRefDtoCopyWith<StatRefDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatRefDtoCopyWith<$Res> {
  factory $StatRefDtoCopyWith(
    StatRefDto value,
    $Res Function(StatRefDto) then,
  ) = _$StatRefDtoCopyWithImpl<$Res, StatRefDto>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$StatRefDtoCopyWithImpl<$Res, $Val extends StatRefDto>
    implements $StatRefDtoCopyWith<$Res> {
  _$StatRefDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatRefDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatRefDtoImplCopyWith<$Res>
    implements $StatRefDtoCopyWith<$Res> {
  factory _$$StatRefDtoImplCopyWith(
    _$StatRefDtoImpl value,
    $Res Function(_$StatRefDtoImpl) then,
  ) = __$$StatRefDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$StatRefDtoImplCopyWithImpl<$Res>
    extends _$StatRefDtoCopyWithImpl<$Res, _$StatRefDtoImpl>
    implements _$$StatRefDtoImplCopyWith<$Res> {
  __$$StatRefDtoImplCopyWithImpl(
    _$StatRefDtoImpl _value,
    $Res Function(_$StatRefDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatRefDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _$StatRefDtoImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StatRefDtoImpl implements _StatRefDto {
  const _$StatRefDtoImpl({required this.name});

  factory _$StatRefDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatRefDtoImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'StatRefDto(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatRefDtoImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of StatRefDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatRefDtoImplCopyWith<_$StatRefDtoImpl> get copyWith =>
      __$$StatRefDtoImplCopyWithImpl<_$StatRefDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatRefDtoImplToJson(this);
  }
}

abstract class _StatRefDto implements StatRefDto {
  const factory _StatRefDto({required final String name}) = _$StatRefDtoImpl;

  factory _StatRefDto.fromJson(Map<String, dynamic> json) =
      _$StatRefDtoImpl.fromJson;

  @override
  String get name;

  /// Create a copy of StatRefDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatRefDtoImplCopyWith<_$StatRefDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonMoveDto _$PokemonMoveDtoFromJson(Map<String, dynamic> json) {
  return _PokemonMoveDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonMoveDto {
  MoveRefDto get move => throw _privateConstructorUsedError;
  @JsonKey(name: 'version_group_details')
  List<MoveVersionDetailDto> get versionGroupDetails =>
      throw _privateConstructorUsedError;

  /// Serializes this PokemonMoveDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonMoveDtoCopyWith<PokemonMoveDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonMoveDtoCopyWith<$Res> {
  factory $PokemonMoveDtoCopyWith(
    PokemonMoveDto value,
    $Res Function(PokemonMoveDto) then,
  ) = _$PokemonMoveDtoCopyWithImpl<$Res, PokemonMoveDto>;
  @useResult
  $Res call({
    MoveRefDto move,
    @JsonKey(name: 'version_group_details')
    List<MoveVersionDetailDto> versionGroupDetails,
  });

  $MoveRefDtoCopyWith<$Res> get move;
}

/// @nodoc
class _$PokemonMoveDtoCopyWithImpl<$Res, $Val extends PokemonMoveDto>
    implements $PokemonMoveDtoCopyWith<$Res> {
  _$PokemonMoveDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? move = null, Object? versionGroupDetails = null}) {
    return _then(
      _value.copyWith(
            move:
                null == move
                    ? _value.move
                    : move // ignore: cast_nullable_to_non_nullable
                        as MoveRefDto,
            versionGroupDetails:
                null == versionGroupDetails
                    ? _value.versionGroupDetails
                    : versionGroupDetails // ignore: cast_nullable_to_non_nullable
                        as List<MoveVersionDetailDto>,
          )
          as $Val,
    );
  }

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MoveRefDtoCopyWith<$Res> get move {
    return $MoveRefDtoCopyWith<$Res>(_value.move, (value) {
      return _then(_value.copyWith(move: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonMoveDtoImplCopyWith<$Res>
    implements $PokemonMoveDtoCopyWith<$Res> {
  factory _$$PokemonMoveDtoImplCopyWith(
    _$PokemonMoveDtoImpl value,
    $Res Function(_$PokemonMoveDtoImpl) then,
  ) = __$$PokemonMoveDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    MoveRefDto move,
    @JsonKey(name: 'version_group_details')
    List<MoveVersionDetailDto> versionGroupDetails,
  });

  @override
  $MoveRefDtoCopyWith<$Res> get move;
}

/// @nodoc
class __$$PokemonMoveDtoImplCopyWithImpl<$Res>
    extends _$PokemonMoveDtoCopyWithImpl<$Res, _$PokemonMoveDtoImpl>
    implements _$$PokemonMoveDtoImplCopyWith<$Res> {
  __$$PokemonMoveDtoImplCopyWithImpl(
    _$PokemonMoveDtoImpl _value,
    $Res Function(_$PokemonMoveDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? move = null, Object? versionGroupDetails = null}) {
    return _then(
      _$PokemonMoveDtoImpl(
        move:
            null == move
                ? _value.move
                : move // ignore: cast_nullable_to_non_nullable
                    as MoveRefDto,
        versionGroupDetails:
            null == versionGroupDetails
                ? _value._versionGroupDetails
                : versionGroupDetails // ignore: cast_nullable_to_non_nullable
                    as List<MoveVersionDetailDto>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonMoveDtoImpl implements _PokemonMoveDto {
  const _$PokemonMoveDtoImpl({
    required this.move,
    @JsonKey(name: 'version_group_details')
    required final List<MoveVersionDetailDto> versionGroupDetails,
  }) : _versionGroupDetails = versionGroupDetails;

  factory _$PokemonMoveDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonMoveDtoImplFromJson(json);

  @override
  final MoveRefDto move;
  final List<MoveVersionDetailDto> _versionGroupDetails;
  @override
  @JsonKey(name: 'version_group_details')
  List<MoveVersionDetailDto> get versionGroupDetails {
    if (_versionGroupDetails is EqualUnmodifiableListView)
      return _versionGroupDetails;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_versionGroupDetails);
  }

  @override
  String toString() {
    return 'PokemonMoveDto(move: $move, versionGroupDetails: $versionGroupDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonMoveDtoImpl &&
            (identical(other.move, move) || other.move == move) &&
            const DeepCollectionEquality().equals(
              other._versionGroupDetails,
              _versionGroupDetails,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    move,
    const DeepCollectionEquality().hash(_versionGroupDetails),
  );

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonMoveDtoImplCopyWith<_$PokemonMoveDtoImpl> get copyWith =>
      __$$PokemonMoveDtoImplCopyWithImpl<_$PokemonMoveDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonMoveDtoImplToJson(this);
  }
}

abstract class _PokemonMoveDto implements PokemonMoveDto {
  const factory _PokemonMoveDto({
    required final MoveRefDto move,
    @JsonKey(name: 'version_group_details')
    required final List<MoveVersionDetailDto> versionGroupDetails,
  }) = _$PokemonMoveDtoImpl;

  factory _PokemonMoveDto.fromJson(Map<String, dynamic> json) =
      _$PokemonMoveDtoImpl.fromJson;

  @override
  MoveRefDto get move;
  @override
  @JsonKey(name: 'version_group_details')
  List<MoveVersionDetailDto> get versionGroupDetails;

  /// Create a copy of PokemonMoveDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonMoveDtoImplCopyWith<_$PokemonMoveDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MoveRefDto _$MoveRefDtoFromJson(Map<String, dynamic> json) {
  return _MoveRefDto.fromJson(json);
}

/// @nodoc
mixin _$MoveRefDto {
  String get name => throw _privateConstructorUsedError;

  /// Serializes this MoveRefDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveRefDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveRefDtoCopyWith<MoveRefDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveRefDtoCopyWith<$Res> {
  factory $MoveRefDtoCopyWith(
    MoveRefDto value,
    $Res Function(MoveRefDto) then,
  ) = _$MoveRefDtoCopyWithImpl<$Res, MoveRefDto>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$MoveRefDtoCopyWithImpl<$Res, $Val extends MoveRefDto>
    implements $MoveRefDtoCopyWith<$Res> {
  _$MoveRefDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveRefDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoveRefDtoImplCopyWith<$Res>
    implements $MoveRefDtoCopyWith<$Res> {
  factory _$$MoveRefDtoImplCopyWith(
    _$MoveRefDtoImpl value,
    $Res Function(_$MoveRefDtoImpl) then,
  ) = __$$MoveRefDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$MoveRefDtoImplCopyWithImpl<$Res>
    extends _$MoveRefDtoCopyWithImpl<$Res, _$MoveRefDtoImpl>
    implements _$$MoveRefDtoImplCopyWith<$Res> {
  __$$MoveRefDtoImplCopyWithImpl(
    _$MoveRefDtoImpl _value,
    $Res Function(_$MoveRefDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveRefDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _$MoveRefDtoImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveRefDtoImpl implements _MoveRefDto {
  const _$MoveRefDtoImpl({required this.name});

  factory _$MoveRefDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveRefDtoImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'MoveRefDto(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveRefDtoImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of MoveRefDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveRefDtoImplCopyWith<_$MoveRefDtoImpl> get copyWith =>
      __$$MoveRefDtoImplCopyWithImpl<_$MoveRefDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveRefDtoImplToJson(this);
  }
}

abstract class _MoveRefDto implements MoveRefDto {
  const factory _MoveRefDto({required final String name}) = _$MoveRefDtoImpl;

  factory _MoveRefDto.fromJson(Map<String, dynamic> json) =
      _$MoveRefDtoImpl.fromJson;

  @override
  String get name;

  /// Create a copy of MoveRefDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveRefDtoImplCopyWith<_$MoveRefDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MoveVersionDetailDto _$MoveVersionDetailDtoFromJson(Map<String, dynamic> json) {
  return _MoveVersionDetailDto.fromJson(json);
}

/// @nodoc
mixin _$MoveVersionDetailDto {
  @JsonKey(name: 'move_learn_method')
  NamedDto get moveLearnMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'version_group')
  NamedDto get versionGroup => throw _privateConstructorUsedError;

  /// Serializes this MoveVersionDetailDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveVersionDetailDtoCopyWith<MoveVersionDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveVersionDetailDtoCopyWith<$Res> {
  factory $MoveVersionDetailDtoCopyWith(
    MoveVersionDetailDto value,
    $Res Function(MoveVersionDetailDto) then,
  ) = _$MoveVersionDetailDtoCopyWithImpl<$Res, MoveVersionDetailDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'move_learn_method') NamedDto moveLearnMethod,
    @JsonKey(name: 'version_group') NamedDto versionGroup,
  });

  $NamedDtoCopyWith<$Res> get moveLearnMethod;
  $NamedDtoCopyWith<$Res> get versionGroup;
}

/// @nodoc
class _$MoveVersionDetailDtoCopyWithImpl<
  $Res,
  $Val extends MoveVersionDetailDto
>
    implements $MoveVersionDetailDtoCopyWith<$Res> {
  _$MoveVersionDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? moveLearnMethod = null, Object? versionGroup = null}) {
    return _then(
      _value.copyWith(
            moveLearnMethod:
                null == moveLearnMethod
                    ? _value.moveLearnMethod
                    : moveLearnMethod // ignore: cast_nullable_to_non_nullable
                        as NamedDto,
            versionGroup:
                null == versionGroup
                    ? _value.versionGroup
                    : versionGroup // ignore: cast_nullable_to_non_nullable
                        as NamedDto,
          )
          as $Val,
    );
  }

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedDtoCopyWith<$Res> get moveLearnMethod {
    return $NamedDtoCopyWith<$Res>(_value.moveLearnMethod, (value) {
      return _then(_value.copyWith(moveLearnMethod: value) as $Val);
    });
  }

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedDtoCopyWith<$Res> get versionGroup {
    return $NamedDtoCopyWith<$Res>(_value.versionGroup, (value) {
      return _then(_value.copyWith(versionGroup: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MoveVersionDetailDtoImplCopyWith<$Res>
    implements $MoveVersionDetailDtoCopyWith<$Res> {
  factory _$$MoveVersionDetailDtoImplCopyWith(
    _$MoveVersionDetailDtoImpl value,
    $Res Function(_$MoveVersionDetailDtoImpl) then,
  ) = __$$MoveVersionDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'move_learn_method') NamedDto moveLearnMethod,
    @JsonKey(name: 'version_group') NamedDto versionGroup,
  });

  @override
  $NamedDtoCopyWith<$Res> get moveLearnMethod;
  @override
  $NamedDtoCopyWith<$Res> get versionGroup;
}

/// @nodoc
class __$$MoveVersionDetailDtoImplCopyWithImpl<$Res>
    extends _$MoveVersionDetailDtoCopyWithImpl<$Res, _$MoveVersionDetailDtoImpl>
    implements _$$MoveVersionDetailDtoImplCopyWith<$Res> {
  __$$MoveVersionDetailDtoImplCopyWithImpl(
    _$MoveVersionDetailDtoImpl _value,
    $Res Function(_$MoveVersionDetailDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? moveLearnMethod = null, Object? versionGroup = null}) {
    return _then(
      _$MoveVersionDetailDtoImpl(
        moveLearnMethod:
            null == moveLearnMethod
                ? _value.moveLearnMethod
                : moveLearnMethod // ignore: cast_nullable_to_non_nullable
                    as NamedDto,
        versionGroup:
            null == versionGroup
                ? _value.versionGroup
                : versionGroup // ignore: cast_nullable_to_non_nullable
                    as NamedDto,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MoveVersionDetailDtoImpl implements _MoveVersionDetailDto {
  const _$MoveVersionDetailDtoImpl({
    @JsonKey(name: 'move_learn_method') required this.moveLearnMethod,
    @JsonKey(name: 'version_group') required this.versionGroup,
  });

  factory _$MoveVersionDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MoveVersionDetailDtoImplFromJson(json);

  @override
  @JsonKey(name: 'move_learn_method')
  final NamedDto moveLearnMethod;
  @override
  @JsonKey(name: 'version_group')
  final NamedDto versionGroup;

  @override
  String toString() {
    return 'MoveVersionDetailDto(moveLearnMethod: $moveLearnMethod, versionGroup: $versionGroup)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveVersionDetailDtoImpl &&
            (identical(other.moveLearnMethod, moveLearnMethod) ||
                other.moveLearnMethod == moveLearnMethod) &&
            (identical(other.versionGroup, versionGroup) ||
                other.versionGroup == versionGroup));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, moveLearnMethod, versionGroup);

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveVersionDetailDtoImplCopyWith<_$MoveVersionDetailDtoImpl>
  get copyWith =>
      __$$MoveVersionDetailDtoImplCopyWithImpl<_$MoveVersionDetailDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MoveVersionDetailDtoImplToJson(this);
  }
}

abstract class _MoveVersionDetailDto implements MoveVersionDetailDto {
  const factory _MoveVersionDetailDto({
    @JsonKey(name: 'move_learn_method') required final NamedDto moveLearnMethod,
    @JsonKey(name: 'version_group') required final NamedDto versionGroup,
  }) = _$MoveVersionDetailDtoImpl;

  factory _MoveVersionDetailDto.fromJson(Map<String, dynamic> json) =
      _$MoveVersionDetailDtoImpl.fromJson;

  @override
  @JsonKey(name: 'move_learn_method')
  NamedDto get moveLearnMethod;
  @override
  @JsonKey(name: 'version_group')
  NamedDto get versionGroup;

  /// Create a copy of MoveVersionDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveVersionDetailDtoImplCopyWith<_$MoveVersionDetailDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

NamedDto _$NamedDtoFromJson(Map<String, dynamic> json) {
  return _NamedDto.fromJson(json);
}

/// @nodoc
mixin _$NamedDto {
  String get name => throw _privateConstructorUsedError;

  /// Serializes this NamedDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NamedDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NamedDtoCopyWith<NamedDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NamedDtoCopyWith<$Res> {
  factory $NamedDtoCopyWith(NamedDto value, $Res Function(NamedDto) then) =
      _$NamedDtoCopyWithImpl<$Res, NamedDto>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$NamedDtoCopyWithImpl<$Res, $Val extends NamedDto>
    implements $NamedDtoCopyWith<$Res> {
  _$NamedDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NamedDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NamedDtoImplCopyWith<$Res>
    implements $NamedDtoCopyWith<$Res> {
  factory _$$NamedDtoImplCopyWith(
    _$NamedDtoImpl value,
    $Res Function(_$NamedDtoImpl) then,
  ) = __$$NamedDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$NamedDtoImplCopyWithImpl<$Res>
    extends _$NamedDtoCopyWithImpl<$Res, _$NamedDtoImpl>
    implements _$$NamedDtoImplCopyWith<$Res> {
  __$$NamedDtoImplCopyWithImpl(
    _$NamedDtoImpl _value,
    $Res Function(_$NamedDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NamedDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null}) {
    return _then(
      _$NamedDtoImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NamedDtoImpl implements _NamedDto {
  const _$NamedDtoImpl({required this.name});

  factory _$NamedDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NamedDtoImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'NamedDto(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NamedDtoImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  /// Create a copy of NamedDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NamedDtoImplCopyWith<_$NamedDtoImpl> get copyWith =>
      __$$NamedDtoImplCopyWithImpl<_$NamedDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NamedDtoImplToJson(this);
  }
}

abstract class _NamedDto implements NamedDto {
  const factory _NamedDto({required final String name}) = _$NamedDtoImpl;

  factory _NamedDto.fromJson(Map<String, dynamic> json) =
      _$NamedDtoImpl.fromJson;

  @override
  String get name;

  /// Create a copy of NamedDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NamedDtoImplCopyWith<_$NamedDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
