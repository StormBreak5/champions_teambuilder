// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sp_allocation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$SpAllocation {
  int get hp => throw _privateConstructorUsedError;
  int get attack => throw _privateConstructorUsedError;
  int get defense => throw _privateConstructorUsedError;
  int get spAtk => throw _privateConstructorUsedError;
  int get spDef => throw _privateConstructorUsedError;
  int get speed => throw _privateConstructorUsedError;

  /// Create a copy of SpAllocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpAllocationCopyWith<SpAllocation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpAllocationCopyWith<$Res> {
  factory $SpAllocationCopyWith(
    SpAllocation value,
    $Res Function(SpAllocation) then,
  ) = _$SpAllocationCopyWithImpl<$Res, SpAllocation>;
  @useResult
  $Res call({int hp, int attack, int defense, int spAtk, int spDef, int speed});
}

/// @nodoc
class _$SpAllocationCopyWithImpl<$Res, $Val extends SpAllocation>
    implements $SpAllocationCopyWith<$Res> {
  _$SpAllocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpAllocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hp = null,
    Object? attack = null,
    Object? defense = null,
    Object? spAtk = null,
    Object? spDef = null,
    Object? speed = null,
  }) {
    return _then(
      _value.copyWith(
            hp:
                null == hp
                    ? _value.hp
                    : hp // ignore: cast_nullable_to_non_nullable
                        as int,
            attack:
                null == attack
                    ? _value.attack
                    : attack // ignore: cast_nullable_to_non_nullable
                        as int,
            defense:
                null == defense
                    ? _value.defense
                    : defense // ignore: cast_nullable_to_non_nullable
                        as int,
            spAtk:
                null == spAtk
                    ? _value.spAtk
                    : spAtk // ignore: cast_nullable_to_non_nullable
                        as int,
            spDef:
                null == spDef
                    ? _value.spDef
                    : spDef // ignore: cast_nullable_to_non_nullable
                        as int,
            speed:
                null == speed
                    ? _value.speed
                    : speed // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpAllocationImplCopyWith<$Res>
    implements $SpAllocationCopyWith<$Res> {
  factory _$$SpAllocationImplCopyWith(
    _$SpAllocationImpl value,
    $Res Function(_$SpAllocationImpl) then,
  ) = __$$SpAllocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int hp, int attack, int defense, int spAtk, int spDef, int speed});
}

/// @nodoc
class __$$SpAllocationImplCopyWithImpl<$Res>
    extends _$SpAllocationCopyWithImpl<$Res, _$SpAllocationImpl>
    implements _$$SpAllocationImplCopyWith<$Res> {
  __$$SpAllocationImplCopyWithImpl(
    _$SpAllocationImpl _value,
    $Res Function(_$SpAllocationImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpAllocation
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hp = null,
    Object? attack = null,
    Object? defense = null,
    Object? spAtk = null,
    Object? spDef = null,
    Object? speed = null,
  }) {
    return _then(
      _$SpAllocationImpl(
        hp:
            null == hp
                ? _value.hp
                : hp // ignore: cast_nullable_to_non_nullable
                    as int,
        attack:
            null == attack
                ? _value.attack
                : attack // ignore: cast_nullable_to_non_nullable
                    as int,
        defense:
            null == defense
                ? _value.defense
                : defense // ignore: cast_nullable_to_non_nullable
                    as int,
        spAtk:
            null == spAtk
                ? _value.spAtk
                : spAtk // ignore: cast_nullable_to_non_nullable
                    as int,
        spDef:
            null == spDef
                ? _value.spDef
                : spDef // ignore: cast_nullable_to_non_nullable
                    as int,
        speed:
            null == speed
                ? _value.speed
                : speed // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc

class _$SpAllocationImpl extends _SpAllocation {
  const _$SpAllocationImpl({
    this.hp = 0,
    this.attack = 0,
    this.defense = 0,
    this.spAtk = 0,
    this.spDef = 0,
    this.speed = 0,
  }) : super._();

  @override
  @JsonKey()
  final int hp;
  @override
  @JsonKey()
  final int attack;
  @override
  @JsonKey()
  final int defense;
  @override
  @JsonKey()
  final int spAtk;
  @override
  @JsonKey()
  final int spDef;
  @override
  @JsonKey()
  final int speed;

  @override
  String toString() {
    return 'SpAllocation(hp: $hp, attack: $attack, defense: $defense, spAtk: $spAtk, spDef: $spDef, speed: $speed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpAllocationImpl &&
            (identical(other.hp, hp) || other.hp == hp) &&
            (identical(other.attack, attack) || other.attack == attack) &&
            (identical(other.defense, defense) || other.defense == defense) &&
            (identical(other.spAtk, spAtk) || other.spAtk == spAtk) &&
            (identical(other.spDef, spDef) || other.spDef == spDef) &&
            (identical(other.speed, speed) || other.speed == speed));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, hp, attack, defense, spAtk, spDef, speed);

  /// Create a copy of SpAllocation
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpAllocationImplCopyWith<_$SpAllocationImpl> get copyWith =>
      __$$SpAllocationImplCopyWithImpl<_$SpAllocationImpl>(this, _$identity);
}

abstract class _SpAllocation extends SpAllocation {
  const factory _SpAllocation({
    final int hp,
    final int attack,
    final int defense,
    final int spAtk,
    final int spDef,
    final int speed,
  }) = _$SpAllocationImpl;
  const _SpAllocation._() : super._();

  @override
  int get hp;
  @override
  int get attack;
  @override
  int get defense;
  @override
  int get spAtk;
  @override
  int get spDef;
  @override
  int get speed;

  /// Create a copy of SpAllocation
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpAllocationImplCopyWith<_$SpAllocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
