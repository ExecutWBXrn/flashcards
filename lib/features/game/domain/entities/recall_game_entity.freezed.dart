// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recall_game_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecallGameEntity {

 List<CardEntity> get flashcards; Set<CardEntity> get chunk; CardEntity get card; bool get isBlur; int get chunkIndex; Set<CardEntity> get checkedChunkCards;
/// Create a copy of RecallGameEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecallGameEntityCopyWith<RecallGameEntity> get copyWith => _$RecallGameEntityCopyWithImpl<RecallGameEntity>(this as RecallGameEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecallGameEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecallGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&const DeepCollectionEquality().equals(other.chunk, _this.chunk)&&(identical(other.card, _this.card) || other.card == _this.card)&&(identical(other.isBlur, _this.isBlur) || other.isBlur == _this.isBlur)&&(identical(other.chunkIndex, _this.chunkIndex) || other.chunkIndex == _this.chunkIndex)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _this.checkedChunkCards));
}


@override
int get hashCode {
  final _this = this as RecallGameEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flashcards),const DeepCollectionEquality().hash(_this.chunk),_this.card,_this.isBlur,_this.chunkIndex,const DeepCollectionEquality().hash(_this.checkedChunkCards));
}

@override
String toString() {
  final _this = this as RecallGameEntity;
  return 'RecallGameEntity(flashcards: ${_this.flashcards}, chunk: ${_this.chunk}, card: ${_this.card}, isBlur: ${_this.isBlur}, chunkIndex: ${_this.chunkIndex}, checkedChunkCards: ${_this.checkedChunkCards})';
}


}

/// @nodoc
abstract mixin class $RecallGameEntityCopyWith<$Res>  {
  factory $RecallGameEntityCopyWith(RecallGameEntity value, $Res Function(RecallGameEntity) _then) = _$RecallGameEntityCopyWithImpl;
@useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, bool isBlur, int chunkIndex, Set<CardEntity> checkedChunkCards
});


$CardEntityCopyWith<$Res> get card;

}
/// @nodoc
class _$RecallGameEntityCopyWithImpl<$Res>
    implements $RecallGameEntityCopyWith<$Res> {
  _$RecallGameEntityCopyWithImpl(this._self, this._then);

  final RecallGameEntity _self;
  final $Res Function(RecallGameEntity) _then;

/// Create a copy of RecallGameEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? isBlur = null,Object? chunkIndex = null,Object? checkedChunkCards = null,}) {
  return _then(RecallGameEntity(
flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,isBlur: null == isBlur ? _self.isBlur : isBlur // ignore: cast_nullable_to_non_nullable
as bool,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,checkedChunkCards: null == checkedChunkCards ? _self.checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}
/// Create a copy of RecallGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res> get card {
  
  return $CardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [RecallGameEntity].
extension RecallGameEntityPatterns on RecallGameEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecallGameEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecallGameEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecallGameEntity value)  $default,){
final _that = this;
switch (_that) {
case _RecallGameEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecallGameEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RecallGameEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isBlur,  int chunkIndex,  Set<CardEntity> checkedChunkCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecallGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.isBlur,_that.chunkIndex,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isBlur,  int chunkIndex,  Set<CardEntity> checkedChunkCards)  $default,) {final _that = this;
switch (_that) {
case _RecallGameEntity():
return $default(_that.flashcards,_that.chunk,_that.card,_that.isBlur,_that.chunkIndex,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  bool isBlur,  int chunkIndex,  Set<CardEntity> checkedChunkCards)?  $default,) {final _that = this;
switch (_that) {
case _RecallGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.isBlur,_that.chunkIndex,_that.checkedChunkCards);case _:
  return null;

}
}

}

/// @nodoc


class _RecallGameEntity implements RecallGameEntity {
  const _RecallGameEntity({required  List<CardEntity> flashcards, required  Set<CardEntity> chunk, required this.card, this.isBlur = true, this.chunkIndex = 0,  Set<CardEntity> checkedChunkCards = const {}}): _flashcards = flashcards,_chunk = chunk,_checkedChunkCards = checkedChunkCards;
  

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
@override@JsonKey() final  bool isBlur;
@override@JsonKey() final  int chunkIndex;
 final  Set<CardEntity> _checkedChunkCards;
@override@JsonKey() Set<CardEntity> get checkedChunkCards {
  if (_checkedChunkCards is EqualUnmodifiableSetView) return _checkedChunkCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_checkedChunkCards);
}


/// Create a copy of RecallGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecallGameEntityCopyWith<_RecallGameEntity> get copyWith => __$RecallGameEntityCopyWithImpl<_RecallGameEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecallGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&const DeepCollectionEquality().equals(other.chunk, _chunk)&&(identical(other.card, card) || other.card == card)&&(identical(other.isBlur, isBlur) || other.isBlur == isBlur)&&(identical(other.chunkIndex, chunkIndex) || other.chunkIndex == chunkIndex)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _checkedChunkCards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flashcards),const DeepCollectionEquality().hash(_chunk),card,isBlur,chunkIndex,const DeepCollectionEquality().hash(_checkedChunkCards));
}

@override
String toString() {
    return 'RecallGameEntity(flashcards: $flashcards, chunk: $chunk, card: $card, isBlur: $isBlur, chunkIndex: $chunkIndex, checkedChunkCards: $checkedChunkCards)';
}


}

/// @nodoc
abstract mixin class _$RecallGameEntityCopyWith<$Res> implements $RecallGameEntityCopyWith<$Res> {
  factory _$RecallGameEntityCopyWith(_RecallGameEntity value, $Res Function(_RecallGameEntity) _then) = __$RecallGameEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, bool isBlur, int chunkIndex, Set<CardEntity> checkedChunkCards
});


@override $CardEntityCopyWith<$Res> get card;

}
/// @nodoc
class __$RecallGameEntityCopyWithImpl<$Res>
    implements _$RecallGameEntityCopyWith<$Res> {
  __$RecallGameEntityCopyWithImpl(this._self, this._then);

  final _RecallGameEntity _self;
  final $Res Function(_RecallGameEntity) _then;

/// Create a copy of RecallGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? isBlur = null,Object? chunkIndex = null,Object? checkedChunkCards = null,}) {
  return _then(_RecallGameEntity(
flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self._chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,isBlur: null == isBlur ? _self.isBlur : isBlur // ignore: cast_nullable_to_non_nullable
as bool,chunkIndex: null == chunkIndex ? _self.chunkIndex : chunkIndex // ignore: cast_nullable_to_non_nullable
as int,checkedChunkCards: null == checkedChunkCards ? _self._checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}

/// Create a copy of RecallGameEntity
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
