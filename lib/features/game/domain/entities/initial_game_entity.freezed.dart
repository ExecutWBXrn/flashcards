// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'initial_game_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InitialGameEntity {

 List<CardEntity> get flashcards; Set<CardEntity> get chunk; Set<CardEntity> get checkedChunkCards;
/// Create a copy of InitialGameEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InitialGameEntityCopyWith<InitialGameEntity> get copyWith => _$InitialGameEntityCopyWithImpl<InitialGameEntity>(this as InitialGameEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InitialGameEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&const DeepCollectionEquality().equals(other.chunk, _this.chunk)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _this.checkedChunkCards));
}


@override
int get hashCode {
  final _this = this as InitialGameEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flashcards),const DeepCollectionEquality().hash(_this.chunk),const DeepCollectionEquality().hash(_this.checkedChunkCards));
}



}

/// @nodoc
abstract mixin class $InitialGameEntityCopyWith<$Res>  {
  factory $InitialGameEntityCopyWith(InitialGameEntity value, $Res Function(InitialGameEntity) _then) = _$InitialGameEntityCopyWithImpl;
@useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, Set<CardEntity> checkedChunkCards
});




}
/// @nodoc
class _$InitialGameEntityCopyWithImpl<$Res>
    implements $InitialGameEntityCopyWith<$Res> {
  _$InitialGameEntityCopyWithImpl(this._self, this._then);

  final InitialGameEntity _self;
  final $Res Function(InitialGameEntity) _then;

/// Create a copy of InitialGameEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flashcards = null,Object? chunk = null,Object? checkedChunkCards = null,}) {
  return _then(InitialGameEntity(
flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,checkedChunkCards: null == checkedChunkCards ? _self.checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [InitialGameEntity].
extension InitialGameEntityPatterns on InitialGameEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InitialGameEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitialGameEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InitialGameEntity value)  $default,){
final _that = this;
switch (_that) {
case _InitialGameEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InitialGameEntity value)?  $default,){
final _that = this;
switch (_that) {
case _InitialGameEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> checkedChunkCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitialGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> checkedChunkCards)  $default,) {final _that = this;
switch (_that) {
case _InitialGameEntity():
return $default(_that.flashcards,_that.chunk,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> checkedChunkCards)?  $default,) {final _that = this;
switch (_that) {
case _InitialGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.checkedChunkCards);case _:
  return null;

}
}

}

/// @nodoc


class _InitialGameEntity extends InitialGameEntity {
  const _InitialGameEntity({required  List<CardEntity> flashcards, required  Set<CardEntity> chunk,  Set<CardEntity> checkedChunkCards = const {}}): _flashcards = flashcards,_chunk = chunk,_checkedChunkCards = checkedChunkCards,super._();
  

 final  List<CardEntity> _flashcards;
@override List<CardEntity> get flashcards {
  if (_flashcards is EqualUnmodifiableListView) return _flashcards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flashcards);
}

 final  Set<CardEntity> _chunk;
@override Set<CardEntity> get chunk {
  if (_chunk is EqualUnmodifiableSetView) return _chunk;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_chunk);
}

 final  Set<CardEntity> _checkedChunkCards;
@override@JsonKey() Set<CardEntity> get checkedChunkCards {
  if (_checkedChunkCards is EqualUnmodifiableSetView) return _checkedChunkCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_checkedChunkCards);
}


/// Create a copy of InitialGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialGameEntityCopyWith<_InitialGameEntity> get copyWith => __$InitialGameEntityCopyWithImpl<_InitialGameEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitialGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&const DeepCollectionEquality().equals(other.chunk, _chunk)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _checkedChunkCards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flashcards),const DeepCollectionEquality().hash(_chunk),const DeepCollectionEquality().hash(_checkedChunkCards));
}



}

/// @nodoc
abstract mixin class _$InitialGameEntityCopyWith<$Res> implements $InitialGameEntityCopyWith<$Res> {
  factory _$InitialGameEntityCopyWith(_InitialGameEntity value, $Res Function(_InitialGameEntity) _then) = __$InitialGameEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, Set<CardEntity> checkedChunkCards
});




}
/// @nodoc
class __$InitialGameEntityCopyWithImpl<$Res>
    implements _$InitialGameEntityCopyWith<$Res> {
  __$InitialGameEntityCopyWithImpl(this._self, this._then);

  final _InitialGameEntity _self;
  final $Res Function(_InitialGameEntity) _then;

/// Create a copy of InitialGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flashcards = null,Object? chunk = null,Object? checkedChunkCards = null,}) {
  return _then(_InitialGameEntity(
flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self._chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,checkedChunkCards: null == checkedChunkCards ? _self._checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}


}

// dart format on
