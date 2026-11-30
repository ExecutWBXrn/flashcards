// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameEntity {

 DeckEntity get deck; Set<CardEntity> get flashcards; int get cycles; GameModeEnum get gameMode; int get currentCycle;
/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameEntityCopyWith<GameEntity> get copyWith => _$GameEntityCopyWithImpl<GameEntity>(this as GameEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GameEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameEntity&&(identical(other.deck, _this.deck) || other.deck == _this.deck)&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&(identical(other.cycles, _this.cycles) || other.cycles == _this.cycles)&&(identical(other.gameMode, _this.gameMode) || other.gameMode == _this.gameMode)&&(identical(other.currentCycle, _this.currentCycle) || other.currentCycle == _this.currentCycle));
}


@override
int get hashCode {
  final _this = this as GameEntity;
  return Object.hash(runtimeType,_this.deck,const DeepCollectionEquality().hash(_this.flashcards),_this.cycles,_this.gameMode,_this.currentCycle);
}



}

/// @nodoc
abstract mixin class $GameEntityCopyWith<$Res>  {
  factory $GameEntityCopyWith(GameEntity value, $Res Function(GameEntity) _then) = _$GameEntityCopyWithImpl;
@useResult
$Res call({
 DeckEntity deck, Set<CardEntity> flashcards, int cycles, GameModeEnum gameMode, int currentCycle
});


$DeckEntityCopyWith<$Res> get deck;

}
/// @nodoc
class _$GameEntityCopyWithImpl<$Res>
    implements $GameEntityCopyWith<$Res> {
  _$GameEntityCopyWithImpl(this._self, this._then);

  final GameEntity _self;
  final $Res Function(GameEntity) _then;

/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deck = null,Object? flashcards = null,Object? cycles = null,Object? gameMode = null,Object? currentCycle = null,}) {
  return _then(GameEntity(
deck: null == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as DeckEntity,flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,cycles: null == cycles ? _self.cycles : cycles // ignore: cast_nullable_to_non_nullable
as int,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameModeEnum,currentCycle: null == currentCycle ? _self.currentCycle : currentCycle // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckEntityCopyWith<$Res> get deck {
  
  return $DeckEntityCopyWith<$Res>(_self.deck, (value) {
    return _then(_self.copyWith(deck: value));
  });
}
}


/// Adds pattern-matching-related methods to [GameEntity].
extension GameEntityPatterns on GameEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GameEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GameEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GameEntity value)  $default,){
final _that = this;
switch (_that) {
case _GameEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GameEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GameEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DeckEntity deck,  Set<CardEntity> flashcards,  int cycles,  GameModeEnum gameMode,  int currentCycle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GameEntity() when $default != null:
return $default(_that.deck,_that.flashcards,_that.cycles,_that.gameMode,_that.currentCycle);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DeckEntity deck,  Set<CardEntity> flashcards,  int cycles,  GameModeEnum gameMode,  int currentCycle)  $default,) {final _that = this;
switch (_that) {
case _GameEntity():
return $default(_that.deck,_that.flashcards,_that.cycles,_that.gameMode,_that.currentCycle);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DeckEntity deck,  Set<CardEntity> flashcards,  int cycles,  GameModeEnum gameMode,  int currentCycle)?  $default,) {final _that = this;
switch (_that) {
case _GameEntity() when $default != null:
return $default(_that.deck,_that.flashcards,_that.cycles,_that.gameMode,_that.currentCycle);case _:
  return null;

}
}

}

/// @nodoc


class _GameEntity extends GameEntity {
  const _GameEntity({required this.deck, required  Set<CardEntity> flashcards, required this.cycles, required this.gameMode, this.currentCycle = 0}): _flashcards = flashcards,super._();
  

@override final  DeckEntity deck;
 final  Set<CardEntity> _flashcards;
@override Set<CardEntity> get flashcards {
  if (_flashcards is EqualUnmodifiableSetView) return _flashcards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_flashcards);
}

@override final  int cycles;
@override final  GameModeEnum gameMode;
@override@JsonKey() final  int currentCycle;

/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GameEntityCopyWith<_GameEntity> get copyWith => __$GameEntityCopyWithImpl<_GameEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GameEntity&&(identical(other.deck, deck) || other.deck == deck)&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&(identical(other.cycles, cycles) || other.cycles == cycles)&&(identical(other.gameMode, gameMode) || other.gameMode == gameMode)&&(identical(other.currentCycle, currentCycle) || other.currentCycle == currentCycle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deck,const DeepCollectionEquality().hash(_flashcards),cycles,gameMode,currentCycle);
}



}

/// @nodoc
abstract mixin class _$GameEntityCopyWith<$Res> implements $GameEntityCopyWith<$Res> {
  factory _$GameEntityCopyWith(_GameEntity value, $Res Function(_GameEntity) _then) = __$GameEntityCopyWithImpl;
@override @useResult
$Res call({
 DeckEntity deck, Set<CardEntity> flashcards, int cycles, GameModeEnum gameMode, int currentCycle
});


@override $DeckEntityCopyWith<$Res> get deck;

}
/// @nodoc
class __$GameEntityCopyWithImpl<$Res>
    implements _$GameEntityCopyWith<$Res> {
  __$GameEntityCopyWithImpl(this._self, this._then);

  final _GameEntity _self;
  final $Res Function(_GameEntity) _then;

/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deck = null,Object? flashcards = null,Object? cycles = null,Object? gameMode = null,Object? currentCycle = null,}) {
  return _then(_GameEntity(
deck: null == deck ? _self.deck : deck // ignore: cast_nullable_to_non_nullable
as DeckEntity,flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,cycles: null == cycles ? _self.cycles : cycles // ignore: cast_nullable_to_non_nullable
as int,gameMode: null == gameMode ? _self.gameMode : gameMode // ignore: cast_nullable_to_non_nullable
as GameModeEnum,currentCycle: null == currentCycle ? _self.currentCycle : currentCycle // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of GameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckEntityCopyWith<$Res> get deck {
  
  return $DeckEntityCopyWith<$Res>(_self.deck, (value) {
    return _then(_self.copyWith(deck: value));
  });
}
}

// dart format on
