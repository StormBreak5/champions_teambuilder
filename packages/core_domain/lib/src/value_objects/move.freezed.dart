// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'move.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Move {
  /// Identificador único do golpe (slug da PokéAPI, ex: 'flamethrower').
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;

  /// Tipo do golpe (ex: 'fire', 'water', 'normal').
  String get type => throw _privateConstructorUsedError;
  MoveCategory get category => throw _privateConstructorUsedError;
  int get pp => throw _privateConstructorUsedError;
  int get power => throw _privateConstructorUsedError;
  int get accuracy => throw _privateConstructorUsedError;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoveCopyWith<Move> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoveCopyWith<$Res> {
  factory $MoveCopyWith(Move value, $Res Function(Move) then) =
      _$MoveCopyWithImpl<$Res, Move>;
  @useResult
  $Res call({
    String id,
    String displayName,
    String type,
    MoveCategory category,
    int pp,
    int power,
    int accuracy,
  });
}

/// @nodoc
class _$MoveCopyWithImpl<$Res, $Val extends Move>
    implements $MoveCopyWith<$Res> {
  _$MoveCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? type = null,
    Object? category = null,
    Object? pp = null,
    Object? power = null,
    Object? accuracy = null,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            displayName:
                null == displayName
                    ? _value.displayName
                    : displayName // ignore: cast_nullable_to_non_nullable
                        as String,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as String,
            category:
                null == category
                    ? _value.category
                    : category // ignore: cast_nullable_to_non_nullable
                        as MoveCategory,
            pp:
                null == pp
                    ? _value.pp
                    : pp // ignore: cast_nullable_to_non_nullable
                        as int,
            power:
                null == power
                    ? _value.power
                    : power // ignore: cast_nullable_to_non_nullable
                        as int,
            accuracy:
                null == accuracy
                    ? _value.accuracy
                    : accuracy // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoveImplCopyWith<$Res> implements $MoveCopyWith<$Res> {
  factory _$$MoveImplCopyWith(
    _$MoveImpl value,
    $Res Function(_$MoveImpl) then,
  ) = __$$MoveImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String displayName,
    String type,
    MoveCategory category,
    int pp,
    int power,
    int accuracy,
  });
}

/// @nodoc
class __$$MoveImplCopyWithImpl<$Res>
    extends _$MoveCopyWithImpl<$Res, _$MoveImpl>
    implements _$$MoveImplCopyWith<$Res> {
  __$$MoveImplCopyWithImpl(_$MoveImpl _value, $Res Function(_$MoveImpl) _then)
    : super(_value, _then);

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? type = null,
    Object? category = null,
    Object? pp = null,
    Object? power = null,
    Object? accuracy = null,
  }) {
    return _then(
      _$MoveImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        displayName:
            null == displayName
                ? _value.displayName
                : displayName // ignore: cast_nullable_to_non_nullable
                    as String,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as String,
        category:
            null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                    as MoveCategory,
        pp:
            null == pp
                ? _value.pp
                : pp // ignore: cast_nullable_to_non_nullable
                    as int,
        power:
            null == power
                ? _value.power
                : power // ignore: cast_nullable_to_non_nullable
                    as int,
        accuracy:
            null == accuracy
                ? _value.accuracy
                : accuracy // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$MoveImpl implements _Move {
  const _$MoveImpl({
    required this.id,
    required this.displayName,
    required this.type,
    required this.category,
    required this.pp,
    this.power = 0,
    this.accuracy = 100,
  });

  /// Identificador único do golpe (slug da PokéAPI, ex: 'flamethrower').
  @override
  final String id;
  @override
  final String displayName;

  /// Tipo do golpe (ex: 'fire', 'water', 'normal').
  @override
  final String type;
  @override
  final MoveCategory category;
  @override
  final int pp;
  @override
  @JsonKey()
  final int power;
  @override
  @JsonKey()
  final int accuracy;

  @override
  String toString() {
    return 'Move(id: $id, displayName: $displayName, type: $type, category: $category, pp: $pp, power: $power, accuracy: $accuracy)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoveImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.pp, pp) || other.pp == pp) &&
            (identical(other.power, power) || other.power == power) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    displayName,
    type,
    category,
    pp,
    power,
    accuracy,
  );

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoveImplCopyWith<_$MoveImpl> get copyWith =>
      __$$MoveImplCopyWithImpl<_$MoveImpl>(this, _$identity);
}

abstract class _Move implements Move {
  const factory _Move({
    required final String id,
    required final String displayName,
    required final String type,
    required final MoveCategory category,
    required final int pp,
    final int power,
    final int accuracy,
  }) = _$MoveImpl;

  /// Identificador único do golpe (slug da PokéAPI, ex: 'flamethrower').
  @override
  String get id;
  @override
  String get displayName;

  /// Tipo do golpe (ex: 'fire', 'water', 'normal').
  @override
  String get type;
  @override
  MoveCategory get category;
  @override
  int get pp;
  @override
  int get power;
  @override
  int get accuracy;

  /// Create a copy of Move
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoveImplCopyWith<_$MoveImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
