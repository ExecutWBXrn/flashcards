// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'write_game_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WriteGameEntity {

 List<CardEntity> get flashcards; Set<CardEntity> get chunk; CardEntity get card; bool get isMistake; bool get isChecked; bool get isTryAgain; int get chunkIndex; Set<CardEntity> get checkedChunkCards;
/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WriteGameEntityCopyWith<WriteGameEntity> get copyWith => _$WriteGameEntityCopyWithImpl<WriteGameEntity>(this as WriteGameEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WriteGameEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WriteGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&const DeepCollectionEquality().equals(other.chunk, _this.chunk)&&(identical(other.card, _this.card) || other.card == _this.card)&&(identical(other.isMistake, _this.isMistake) || other.isMistake == _this.isMistake)&&(identical(other.isChecked, _this.isChecked) || other.isChecked == _this.isChecked)&&(identical(other.isTryAgain, _this.isTryAgain) || other.isTryAgain == _this.isTryAgain)&&(identical(other.chunkIndex, _this.chunkIndex) || other.chunkIndex == _this.chunkIndex)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _this.checkedChunkCards));
}


@override
int get hashCode {
  final _this = this as WriteGameEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flashcards),const DeepCollectionEquality().hash(_this.chunk),_this.card,_this.isMistake,_this.isChecked,_this.isTryAgain,_this.chunkIndex,const DeepCollectionEquality().hash(_this.checkedChunkCards));
}

@override
String toString() {
  final _this = this as WriteGameEntity;
  return 'WriteGameEntity(flashcards: ${_this.flashcards}, chunk: ${_this.chunk}, card: ${_this.card}, isMistake: ${_this.isMistake}, isChecked: ${_this.isChecked}, isTryAgain: ${_this.isTryAgain}, chunkIndex: ${_this.chunkIndex}, checkedChunkCards: ${_this.checkedChunkCards})';
}


}

/// @nodoc
abstract mixin class $WriteGameEntityCopyWith<$Res>  {
  factory $WriteGameEntityCopyWith(WriteGameEntity value, $Res Function(WriteGameEntity) _then) = _$WriteGameEntityCopyWithImpl;
@useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, bool isMistake, bool isChecked, bool isTryAgain, int chunkIndex, Set<CardEntity> checkedChunkCards
});


$CardEntityCopyWith<$Res> get card;

}
/// @nodoc
class _$WriteGameEntityCopyWithImpl<$Res>
    implements $WriteGameEntityCopyWith<$Res> {
  _$WriteGameEntityCopyWithImpl(this._self, this._then);

  final WriteGameEntity _self;
  final $Res Function(WriteGameEntity) _then;

/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? isMistake = null,Object? isChecked = null,Object? isTryAgain = null,Object? chunkIndex = null,Object? checkedChunkCards = null,}) {
  return _then(WriteGameEntity(
flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,isMistake: null == isMistake ? _self.isMistake : isMistake // ignore: cast_nullable_to_non_nullable
as bool,isChecked: null == isChecked ? _self.isChecked : isChecked // ignore: cast_nullable_to_non_nullable
as bool,isTryAgain: null == isTryAgain ? _self.isTryAgain : isTryAgain // ignore: cast_nullable_to_non_nullable
as bool,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,checkedChunkCards: null == checkedChunkCards ? _self.checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}
/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res> get card {
  
  return $CardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [WriteGameEntity].
extension WriteGameEntityPatterns on WriteGameEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WriteGameEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WriteGameEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WriteGameEntity value)  $default,){
final _that = this;
switch (_that) {
case _WriteGameEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WriteGameEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WriteGameEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isMistake,  bool isChecked,  bool isTryAgain,  int chunkIndex,  Set<CardEntity> checkedChunkCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WriteGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.isMistake,_that.isChecked,_that.isTryAgain,_that.chunkIndex,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isMistake,  bool isChecked,  bool isTryAgain,  int chunkIndex,  Set<CardEntity> checkedChunkCards)  $default,) {final _that = this;
switch (_that) {
case _WriteGameEntity():
return $default(_that.flashcards,_that.chunk,_that.card,_that.isMistake,_that.isChecked,_that.isTryAgain,_that.chunkIndex,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isMistake,  bool isChecked,  bool isTryAgain,  int chunkIndex,  Set<CardEntity> checkedChunkCards)?  $default,) {final _that = this;
switch (_that) {
case _WriteGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.isMistake,_that.isChecked,_that.isTryAgain,_that.chunkIndex,_that.checkedChunkCards);case _:
  return null;

}
}

}

/// @nodoc


class _WriteGameEntity implements WriteGameEntity {
  const _WriteGameEntity({required  List<CardEntity> flashcards, required  Set<CardEntity> chunk, required this.card, this.isMistake = false, this.isChecked = false, this.isTryAgain = false, this.chunkIndex = 0,  Set<CardEntity> checkedChunkCards = const {}}): _flashcards = flashcards,_chunk = chunk,_checkedChunkCards = checkedChunkCards;
  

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

@override final  CardEntity card;
@override@JsonKey() final  bool isMistake;
@override@JsonKey() final  bool isChecked;
@override@JsonKey() final  bool isTryAgain;
@override@JsonKey() final  int chunkIndex;
 final  Set<CardEntity> _checkedChunkCards;
@override@JsonKey() Set<CardEntity> get checkedChunkCards {
  if (_checkedChunkCards is EqualUnmodifiableSetView) return _checkedChunkCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_checkedChunkCards);
}


/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WriteGameEntityCopyWith<_WriteGameEntity> get copyWith => __$WriteGameEntityCopyWithImpl<_WriteGameEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WriteGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&const DeepCollectionEquality().equals(other.chunk, _chunk)&&(identical(other.card, card) || other.card == card)&&(identical(other.isMistake, isMistake) || other.isMistake == isMistake)&&(identical(other.isChecked, isChecked) || other.isChecked == isChecked)&&(identical(other.isTryAgain, isTryAgain) || other.isTryAgain == isTryAgain)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _checkedChunkCards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flashcards),const DeepCollectionEquality().hash(_chunk),card,isMistake,isChecked,isTryAgain,chunkIndex,const DeepCollectionEquality().hash(_checkedChunkCards));
}

@override
String toString() {
    return 'WriteGameEntity(flashcards: $flashcards, chunk: $chunk, card: $card, isMistake: $isMistake, isChecked: $isChecked, isTryAgain: $isTryAgain, chunkIndex: $chunkIndex, checkedChunkCards: $checkedChunkCards)';
}


}

/// @nodoc
abstract mixin class _$WriteGameEntityCopyWith<$Res> implements $WriteGameEntityCopyWith<$Res> {
  factory _$WriteGameEntityCopyWith(_WriteGameEntity value, $Res Function(_WriteGameEntity) _then) = __$WriteGameEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, bool isMistake, bool isChecked, bool isTryAgain, int chunkIndex, Set<CardEntity> checkedChunkCards
});


@override $CardEntityCopyWith<$Res> get card;

}
/// @nodoc
class __$WriteGameEntityCopyWithImpl<$Res>
    implements _$WriteGameEntityCopyWith<$Res> {
  __$WriteGameEntityCopyWithImpl(this._self, this._then);

  final _WriteGameEntity _self;
  final $Res Function(_WriteGameEntity) _then;

/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? isMistake = null,Object? isChecked = null,Object? isTryAgain = null,Object? chunkIndex = null,Object? checkedChunkCards = null,}) {
  return _then(_WriteGameEntity(
flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self._chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,isMistake: null == isMistake ? _self.isMistake : isMistake // ignore: cast_nullable_to_non_nullable
as bool,isChecked: null == isChecked ? _self.isChecked : isChecked // ignore: cast_nullable_to_non_nullable
as bool,isTryAgain: null == isTryAgain ? _self.isTryAgain : isTryAgain // ignore: cast_nullable_to_non_nullable
as bool,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,checkedChunkCards: null == checkedChunkCards ? _self._checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}

/// Create a copy of WriteGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res> get card {
  
  return $CardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

// dart format on
