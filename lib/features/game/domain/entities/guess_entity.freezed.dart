// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'guess_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GuessEntity {

 List<CardEntity> get flashcards; Set<CardEntity> get chunk; CardEntity get card; List<CardEntity> get shuffledChunk; CardEntity? get checkedCard; CardEntity? get incorrectCard; int get cardNumber; bool? get isCorrect; Set<CardEntity> get checkedChunkCards;
/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuessEntityCopyWith<GuessEntity> get copyWith => _$GuessEntityCopyWithImpl<GuessEntity>(this as GuessEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GuessEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GuessEntity&&const DeepCollectionEquality().equals(other.flashcards, _this.flashcards)&&const DeepCollectionEquality().equals(other.chunk, _this.chunk)&&(identical(other.card, _this.card) || other.card == _this.card)&&const DeepCollectionEquality().equals(other.shuffledChunk, _this.shuffledChunk)&&(identical(other.checkedCard, _this.checkedCard) || other.checkedCard == _this.checkedCard)&&(identical(other.incorrectCard, _this.incorrectCard) || other.incorrectCard == _this.incorrectCard)&&(identical(other.cardNumber, _this.cardNumber) || other.cardNumber == _this.cardNumber)&&(identical(other.isCorrect, _this.isCorrect) || other.isCorrect == _this.isCorrect)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _this.checkedChunkCards));
}


@override
int get hashCode {
  final _this = this as GuessEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.flashcards),const DeepCollectionEquality().hash(_this.chunk),_this.card,const DeepCollectionEquality().hash(_this.shuffledChunk),_this.checkedCard,_this.incorrectCard,_this.cardNumber,_this.isCorrect,const DeepCollectionEquality().hash(_this.checkedChunkCards));
}



}

/// @nodoc
abstract mixin class $GuessEntityCopyWith<$Res>  {
  factory $GuessEntityCopyWith(GuessEntity value, $Res Function(GuessEntity) _then) = _$GuessEntityCopyWithImpl;
@useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, List<CardEntity> shuffledChunk, CardEntity? checkedCard, CardEntity? incorrectCard, int cardNumber, bool? isCorrect, Set<CardEntity> checkedChunkCards
});


$CardEntityCopyWith<$Res> get card;$CardEntityCopyWith<$Res>? get checkedCard;$CardEntityCopyWith<$Res>? get incorrectCard;

}
/// @nodoc
class _$GuessEntityCopyWithImpl<$Res>
    implements $GuessEntityCopyWith<$Res> {
  _$GuessEntityCopyWithImpl(this._self, this._then);

  final GuessEntity _self;
  final $Res Function(GuessEntity) _then;

/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? shuffledChunk = null,Object? checkedCard = freezed,Object? incorrectCard = freezed,Object? cardNumber = null,Object? isCorrect = freezed,Object? checkedChunkCards = null,}) {
  return _then(GuessEntity(
flashcards: null == flashcards ? _self.flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self.chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,shuffledChunk: null == shuffledChunk ? _self.shuffledChunk : shuffledChunk // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,checkedCard: freezed == checkedCard ? _self.checkedCard : checkedCard // ignore: cast_nullable_to_non_nullable
as CardEntity?,incorrectCard: freezed == incorrectCard ? _self.incorrectCard : incorrectCard // ignore: cast_nullable_to_non_nullable
as CardEntity?,cardNumber: null == cardNumber ? _self.cardNumber : cardNumber // ignore: cast_nullable_to_non_nullable
as int,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,checkedChunkCards: null == checkedChunkCards ? _self.checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}
/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res> get card {
  
  return $CardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedCard {
    if (_self.checkedCard == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedCard!, (value) {
    return _then(_self.copyWith(checkedCard: value));
  });
}/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get incorrectCard {
    if (_self.incorrectCard == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.incorrectCard!, (value) {
    return _then(_self.copyWith(incorrectCard: value));
  });
}
}


/// Adds pattern-matching-related methods to [GuessEntity].
extension GuessEntityPatterns on GuessEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GuessEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GuessEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GuessEntity value)  $default,){
final _that = this;
switch (_that) {
case _GuessEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GuessEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GuessEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  List<CardEntity> shuffledChunk,  CardEntity? checkedCard,  CardEntity? incorrectCard,  int cardNumber,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GuessEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.shuffledChunk,_that.checkedCard,_that.incorrectCard,_that.cardNumber,_that.isCorrect,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  List<CardEntity> shuffledChunk,  CardEntity? checkedCard,  CardEntity? incorrectCard,  int cardNumber,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)  $default,) {final _that = this;
switch (_that) {
case _GuessEntity():
return $default(_that.flashcards,_that.chunk,_that.card,_that.shuffledChunk,_that.checkedCard,_that.incorrectCard,_that.cardNumber,_that.isCorrect,_that.checkedChunkCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CardEntity> flashcards,  Set<CardEntity> chunk,  CardEntity card,  List<CardEntity> shuffledChunk,  CardEntity? checkedCard,  CardEntity? incorrectCard,  int cardNumber,  bool? isCorrect,  Set<CardEntity> checkedChunkCards)?  $default,) {final _that = this;
switch (_that) {
case _GuessEntity() when $default != null:
return $default(_that.flashcards,_that.chunk,_that.card,_that.shuffledChunk,_that.checkedCard,_that.incorrectCard,_that.cardNumber,_that.isCorrect,_that.checkedChunkCards);case _:
  return null;

}
}

}

/// @nodoc


class _GuessEntity extends GuessEntity {
  const _GuessEntity({required  List<CardEntity> flashcards, required  Set<CardEntity> chunk, required this.card, required  List<CardEntity> shuffledChunk, this.checkedCard = null, this.incorrectCard = null, this.cardNumber = 0, this.isCorrect = null,  Set<CardEntity> checkedChunkCards = const {}}): _flashcards = flashcards,_chunk = chunk,_shuffledChunk = shuffledChunk,_checkedChunkCards = checkedChunkCards,super._();
  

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
 final  List<CardEntity> _shuffledChunk;
@override List<CardEntity> get shuffledChunk {
  if (_shuffledChunk is EqualUnmodifiableListView) return _shuffledChunk;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shuffledChunk);
}

@override@JsonKey() final  CardEntity? checkedCard;
@override@JsonKey() final  CardEntity? incorrectCard;
@override@JsonKey() final  int cardNumber;
@override@JsonKey() final  bool? isCorrect;
 final  Set<CardEntity> _checkedChunkCards;
@override@JsonKey() Set<CardEntity> get checkedChunkCards {
  if (_checkedChunkCards is EqualUnmodifiableSetView) return _checkedChunkCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_checkedChunkCards);
}


/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuessEntityCopyWith<_GuessEntity> get copyWith => __$GuessEntityCopyWithImpl<_GuessEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GuessEntity&&const DeepCollectionEquality().equals(other.flashcards, _flashcards)&&const DeepCollectionEquality().equals(other.chunk, _chunk)&&(identical(other.card, card) || other.card == card)&&const DeepCollectionEquality().equals(other.shuffledChunk, _shuffledChunk)&&(identical(other.checkedCard, checkedCard) || other.checkedCard == checkedCard)&&(identical(other.incorrectCard, incorrectCard) || other.incorrectCard == incorrectCard)&&(identical(other.cardNumber, cardNumber) || other.cardNumber == cardNumber)&&(identical(other.isCorrect, isCorrect) || other.isCorrect == isCorrect)&&const DeepCollectionEquality().equals(other.checkedChunkCards, _checkedChunkCards));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_flashcards),const DeepCollectionEquality().hash(_chunk),card,const DeepCollectionEquality().hash(_shuffledChunk),checkedCard,incorrectCard,cardNumber,isCorrect,const DeepCollectionEquality().hash(_checkedChunkCards));
}



}

/// @nodoc
abstract mixin class _$GuessEntityCopyWith<$Res> implements $GuessEntityCopyWith<$Res> {
  factory _$GuessEntityCopyWith(_GuessEntity value, $Res Function(_GuessEntity) _then) = __$GuessEntityCopyWithImpl;
@override @useResult
$Res call({
 List<CardEntity> flashcards, Set<CardEntity> chunk, CardEntity card, List<CardEntity> shuffledChunk, CardEntity? checkedCard, CardEntity? incorrectCard, int cardNumber, bool? isCorrect, Set<CardEntity> checkedChunkCards
});


@override $CardEntityCopyWith<$Res> get card;@override $CardEntityCopyWith<$Res>? get checkedCard;@override $CardEntityCopyWith<$Res>? get incorrectCard;

}
/// @nodoc
class __$GuessEntityCopyWithImpl<$Res>
    implements _$GuessEntityCopyWith<$Res> {
  __$GuessEntityCopyWithImpl(this._self, this._then);

  final _GuessEntity _self;
  final $Res Function(_GuessEntity) _then;

/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flashcards = null,Object? chunk = null,Object? card = null,Object? shuffledChunk = null,Object? checkedCard = freezed,Object? incorrectCard = freezed,Object? cardNumber = null,Object? isCorrect = freezed,Object? checkedChunkCards = null,}) {
  return _then(_GuessEntity(
flashcards: null == flashcards ? _self._flashcards : flashcards // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,chunk: null == chunk ? _self._chunk : chunk // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as CardEntity,shuffledChunk: null == shuffledChunk ? _self._shuffledChunk : shuffledChunk // ignore: cast_nullable_to_non_nullable
as List<CardEntity>,checkedCard: freezed == checkedCard ? _self.checkedCard : checkedCard // ignore: cast_nullable_to_non_nullable
as CardEntity?,incorrectCard: freezed == incorrectCard ? _self.incorrectCard : incorrectCard // ignore: cast_nullable_to_non_nullable
as CardEntity?,cardNumber: null == cardNumber ? _self.cardNumber : cardNumber // ignore: cast_nullable_to_non_nullable
as int,isCorrect: freezed == isCorrect ? _self.isCorrect : isCorrect // ignore: cast_nullable_to_non_nullable
as bool?,checkedChunkCards: null == checkedChunkCards ? _self._checkedChunkCards : checkedChunkCards // ignore: cast_nullable_to_non_nullable
as Set<CardEntity>,
  ));
}

/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res> get card {
  
  return $CardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get checkedCard {
    if (_self.checkedCard == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.checkedCard!, (value) {
    return _then(_self.copyWith(checkedCard: value));
  });
}/// Create a copy of GuessEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardEntityCopyWith<$Res>? get incorrectCard {
    if (_self.incorrectCard == null) {
    return null;
  }

  return $CardEntityCopyWith<$Res>(_self.incorrectCard!, (value) {
    return _then(_self.copyWith(incorrectCard: value));
  });
}
}

// dart format on
