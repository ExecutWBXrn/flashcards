// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connect_game_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectGameEntity {

 List<CardEntity> get flashcards; Set<CardEntity> get chunk; Set<CardEntity> get chunkL; Set<CardEntity> get chunkR; CardEntity? get checkedL; CardEntity? get checkedR; bool? get isCorrect; Set<CardEntity> get checkedChunkCards;
/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectGameEntityCopyWith<ConnectGameEntity> get copyWith => _$ConnectGameEntityCopyWithImpl<ConnectGameEntity>(this as ConnectGameEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConnectGameEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&const DeepCollectionEquality().equals(other.chunk, _this.chunk)&&const DeepCollectionEquality().equals(other.chunkL, _this.chunkL)&&const DeepCollectionEquality().equals(other.chunkR, _this.chunkR)&&(identical(other.checkedL, _this.checkedL) || other.checkedL == _this.checkedL)&&(identical(other.checkedR, _this.checkedR) || other.checkedR == _this.checkedR)&&(identical(other.isCorrect, _this.isCorrect) || other.isCorrect == _this.isCorrect)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _this.checkedChunkCards));
}


@override
int get hashCode {
  final _this = this as ConnectGameEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flashcards),const DeepCollectionEquality().hash(_this.chunk),const DeepCollectionEquality().hash(_this.chunkL),const DeepCollectionEquality().hash(_this.chunkR),_this.checkedL,_this.checkedR,_this.isCorrect,const DeepCollectionEquality().hash(_this.checkedChunkCards));
}

@override
String toString() {
  final _this = this as ConnectGameEntity;
  return 'ConnectGameEntity(flashcards: ${_this.flashcards}, chunk: ${_this.chunk}, chunkL: ${_this.chunkL}, chunkR: ${_this.chunkR}, checkedL: ${_this.checkedL}, checkedR: ${_this.checkedR}, isCorrect: ${_this.isCorrect}, checkedChunkCards: ${_this.checkedChunkCards})';
}


}

/// @nodoc
abstract mixin class $ConnectGameEntityCopyWith<$Res>  {
  factory $ConnectGameEntityCopyWith(ConnectGameEntity value, $Res Function(ConnectGameEntity) _then) = _$ConnectGameEntityCopyWithImpl;
@useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, Set<CardEntity> chunkL, Set<CardEntity> chunkR, CardEntity? checkedL, CardEntity? checkedR, bool? isCorrect, Set<CardEntity> checkedChunkCards
});


$CardEntityCopyWith<$Res>? get checkedL;$CardEntityCopyWith<$Res>? get checkedR;

}
/// @nodoc
class _$ConnectGameEntityCopyWithImpl<$Res>
    implements $ConnectGameEntityCopyWith<$Res> {
  _$ConnectGameEntityCopyWithImpl(this._self, this._then);

  final ConnectGameEntity _self;
  final $Res Function(ConnectGameEntity) _then;

/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flashcards = null,Object? chunk = null,Object? chunkL = null,Object? chunkR = null,Object? checkedL = freezed,Object? checkedR = freezed,Object? isCorrect = freezed,Object? checkedChunkCards = null,}) {
  return _then(ConnectGameEntity(
flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,chunkL: null == chunkL ? _self.chunkL : chunkL // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,chunkR: null == chunkR ? _self.chunkR : chunkR // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,checkedL: freezed == checkedL ? _self.checkedL : checkedL // ignore: cast_nullable_to_non_nullable
as CardEntity?,checkedR: freezed == checkedR ? _self.checkedR : checkedR // ignore: cast_nullable_to_non_nullable
as CardEntity?,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,checkedChunkCards: null == checkedChunkCards ? _self.checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}
/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedL {
    if (_self.checkedL == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedL!, (value) {
    return _then(_self.copyWith(checkedL: value));
  });
}/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedR {
    if (_self.checkedR == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedR!, (value) {
    return _then(_self.copyWith(checkedR: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConnectGameEntity].
extension ConnectGameEntityPatterns on ConnectGameEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectGameEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectGameEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectGameEntity value)  $default,){
final _that = this;
switch (_that) {
case _ConnectGameEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectGameEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectGameEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> chunkL,  Set<CardEntity> chunkR,  CardEntity? checkedL,  CardEntity? checkedR,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.chunkL,_that.chunkR,_that.checkedL,_that.checkedR,_that.isCorrect,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> chunkL,  Set<CardEntity> chunkR,  CardEntity? checkedL,  CardEntity? checkedR,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)  $default,) {final _that = this;
switch (_that) {
case _ConnectGameEntity():
return $default(_that.flashcards,_that.chunk,_that.chunkL,_that.chunkR,_that.checkedL,_that.checkedR,_that.isCorrect,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  Set<CardEntity> chunkL,  Set<CardEntity> chunkR,  CardEntity? checkedL,  CardEntity? checkedR,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)?  $default,) {final _that = this;
switch (_that) {
case _ConnectGameEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.chunkL,_that.chunkR,_that.checkedL,_that.checkedR,_that.isCorrect,_that.checkedChunkCards);case _:
  return null;

}
}

}

/// @nodoc


class _ConnectGameEntity implements ConnectGameEntity {
  const _ConnectGameEntity({required  List<CardEntity> flashcards, required  Set<CardEntity> chunk, required  Set<CardEntity> chunkL, required  Set<CardEntity> chunkR, this.checkedL = null, this.checkedR = null, this.isCorrect = null,  Set<CardEntity> checkedChunkCards = const {}}): _flashcards = flashcards,_chunk = chunk,_chunkL = chunkL,_chunkR = chunkR,_checkedChunkCards = checkedChunkCards;
  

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

 final  Set<CardEntity> _chunkL;
@override Set<CardEntity> get chunkL {
  if (_chunkL is EqualUnmodifiableSetView) return _chunkL;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_chunkL);
}

 final  Set<CardEntity> _chunkR;
@override Set<CardEntity> get chunkR {
  if (_chunkR is EqualUnmodifiableSetView) return _chunkR;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_chunkR);
}

@override@JsonKey() final  CardEntity? checkedL;
@override@JsonKey() final  CardEntity? checkedR;
@override@JsonKey() final  bool? isCorrect;
 final  Set<CardEntity> _checkedChunkCards;
@override@JsonKey() Set<CardEntity> get checkedChunkCards {
  if (_checkedChunkCards is EqualUnmodifiableSetView) return _checkedChunkCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_checkedChunkCards);
}


/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectGameEntityCopyWith<_ConnectGameEntity> get copyWith => __$ConnectGameEntityCopyWithImpl<_ConnectGameEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectGameEntity&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&const DeepCollectionEquality().equals(other.chunk, _chunk)&&const DeepCollectionEquality().equals(other.chunkL, _chunkL)&&const DeepCollectionEquality().equals(other.chunkR, _chunkR)&&(identical(other.checkedL, checkedL) || other.checkedL == checkedL)&&(identical(other.checkedR, checkedR) || other.checkedR == checkedR)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _checkedChunkCards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flashcards),const DeepCollectionEquality().hash(_chunk),const DeepCollectionEquality().hash(_chunkL),const DeepCollectionEquality().hash(_chunkR),checkedL,checkedR,isCorrect,const DeepCollectionEquality().hash(_checkedChunkCards));
}

@override
String toString() {
    return 'ConnectGameEntity(flashcards: $flashcards, chunk: $chunk, chunkL: $chunkL, chunkR: $chunkR, checkedL: $checkedL, checkedR: $checkedR, isCorrect: $isCorrect, checkedChunkCards: $checkedChunkCards)';
}


}

/// @nodoc
abstract mixin class _$ConnectGameEntityCopyWith<$Res> implements $ConnectGameEntityCopyWith<$Res> {
  factory _$ConnectGameEntityCopyWith(_ConnectGameEntity value, $Res Function(_ConnectGameEntity) _then) = __$ConnectGameEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, Set<CardEntity> chunkL, Set<CardEntity> chunkR, CardEntity? checkedL, CardEntity? checkedR, bool? isCorrect, Set<CardEntity> checkedChunkCards
});


@override $CardEntityCopyWith<$Res>? get checkedL;@override $CardEntityCopyWith<$Res>? get checkedR;

}
/// @nodoc
class __$ConnectGameEntityCopyWithImpl<$Res>
    implements _$ConnectGameEntityCopyWith<$Res> {
  __$ConnectGameEntityCopyWithImpl(this._self, this._then);

  final _ConnectGameEntity _self;
  final $Res Function(_ConnectGameEntity) _then;

/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flashcards = null,Object? chunk = null,Object? chunkL = null,Object? chunkR = null,Object? checkedL = freezed,Object? checkedR = freezed,Object? isCorrect = freezed,Object? checkedChunkCards = null,}) {
  return _then(_ConnectGameEntity(
flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self._chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,chunkL: null == chunkL ? _self._chunkL : chunkL // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,chunkR: null == chunkR ? _self._chunkR : chunkR // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,checkedL: freezed == checkedL ? _self.checkedL : checkedL // ignore: cast_nullable_to_non_nullable
as CardEntity?,checkedR: freezed == checkedR ? _self.checkedR : checkedR // ignore: cast_nullable_to_non_nullable
as CardEntity?,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,checkedChunkCards: null == checkedChunkCards ? _self._checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}

/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedL {
    if (_self.checkedL == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedL!, (value) {
    return _then(_self.copyWith(checkedL: value));
  });
}/// Create a copy of ConnectGameEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedR {
    if (_self.checkedR == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedR!, (value) {
    return _then(_self.copyWith(checkedR: value));
  });
}
}

// dart format on
