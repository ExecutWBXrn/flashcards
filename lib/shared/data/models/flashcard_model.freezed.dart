// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flashcard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardModel {

 String get id; String get deckId; String get userId; String get front; String get back;@TimestampConverter() DateTime get createdAt;@TimestampConverter() DateTime get updatedAt; String? get hint; String? get imageUrl; String? get audioUrl; FlashcardState get state; int get repetitions; int get interval; double get easeFactor; List<String> get parentIds;@TimestampConverter() DateTime? get nextReviewAt;@TimestampConverter() DateTime? get lastReviewedAt;
/// Create a copy of CardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardModelCopyWith<CardModel> get copyWith => _$CardModelCopyWithImpl<CardModel>(this as CardModel, _$identity);

  /// Serializes this CardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.deckId, _this.deckId) || other.deckId == _this.deckId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.front, _this.front) || other.front == _this.front)&&(identical(other.back, _this.back) || other.back == _this.back)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.repetitions, _this.repetitions) || other.repetitions == _this.repetitions)&&(identical(other.interval, _this.interval) || other.interval == _this.interval)&&(identical(other.easeFactor, _this.easeFactor) || other.easeFactor == _this.easeFactor)&&const DeepCollectionEquality().equals(other.parentIds, _this.parentIds)&&(identical(other.nextReviewAt, _this.nextReviewAt) || other.nextReviewAt == _this.nextReviewAt)&&(identical(other.lastReviewedAt, _this.lastReviewedAt) || other.lastReviewedAt == _this.lastReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CardModel;
  return Object.hash(runtimeType,_this.id,_this.deckId,_this.userId,_this.front,_this.back,_this.createdAt,_this.updatedAt,_this.hint,_this.imageUrl,_this.audioUrl,_this.state,_this.repetitions,_this.interval,_this.easeFactor,const DeepCollectionEquality().hash(_this.parentIds),_this.nextReviewAt,_this.lastReviewedAt);
}

@override
String toString() {
  final _this = this as CardModel;
  return 'CardModel(id: ${_this.id}, deckId: ${_this.deckId}, userId: ${_this.userId}, front: ${_this.front}, back: ${_this.back}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, hint: ${_this.hint}, imageUrl: ${_this.imageUrl}, audioUrl: ${_this.audioUrl}, state: ${_this.state}, repetitions: ${_this.repetitions}, interval: ${_this.interval}, easeFactor: ${_this.easeFactor}, parentIds: ${_this.parentIds}, nextReviewAt: ${_this.nextReviewAt}, lastReviewedAt: ${_this.lastReviewedAt})';
}


}

/// @nodoc
abstract mixin class $CardModelCopyWith<$Res>  {
  factory $CardModelCopyWith(CardModel value, $Res Function(CardModel) _then) = _$CardModelCopyWithImpl;
@useResult
$Res call({
 String id, String deckId, String userId, String front, String back,@TimestampConverter() DateTime createdAt,@TimestampConverter() DateTime updatedAt, String? hint, String? imageUrl, String? audioUrl, FlashcardState state, int repetitions, int interval, double easeFactor, List<String> parentIds,@TimestampConverter() DateTime? nextReviewAt,@TimestampConverter() DateTime? lastReviewedAt
});




}
/// @nodoc
class _$CardModelCopyWithImpl<$Res>
    implements $CardModelCopyWith<$Res> {
  _$CardModelCopyWithImpl(this._self, this._then);

  final CardModel _self;
  final $Res Function(CardModel) _then;

/// Create a copy of CardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? deckId = null,Object? userId = null,Object? front = null,Object? back = null,Object? createdAt = null,Object? updatedAt = null,Object? hint = freezed,Object? imageUrl = freezed,Object? audioUrl = freezed,Object? state = null,Object? repetitions = null,Object? interval = null,Object? easeFactor = null,Object? parentIds = null,Object? nextReviewAt = freezed,Object? lastReviewedAt = freezed,}) {
  return _then(CardModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deckId: null == deckId ? _self.deckId : deckId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as String,back: null == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FlashcardState,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int,easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,parentIds: null == parentIds ? _self.parentIds : parentIds // ignore: cast_nullable_to_non_nullable
as List<String>,nextReviewAt: freezed == nextReviewAt ? _self.nextReviewAt : nextReviewAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CardModel].
extension CardModelPatterns on CardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardModel value)  $default,){
final _that = this;
switch (_that) {
case _CardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String deckId,  String userId,  String front,  String back, @TimestampConverter()  DateTime createdAt, @TimestampConverter()  DateTime updatedAt,  String? hint,  String? imageUrl,  String? audioUrl,  FlashcardState state,  int repetitions,  int interval,  double easeFactor,  List<String> parentIds, @TimestampConverter()  DateTime? nextReviewAt, @TimestampConverter()  DateTime? lastReviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardModel() when $default != null:
return $default(_that.id,_that.deckId,_that.userId,_that.front,_that.back,_that.createdAt,_that.updatedAt,_that.hint,_that.imageUrl,_that.audioUrl,_that.state,_that.repetitions,_that.interval,_that.easeFactor,_that.parentIds,_that.nextReviewAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String deckId,  String userId,  String front,  String back, @TimestampConverter()  DateTime createdAt, @TimestampConverter()  DateTime updatedAt,  String? hint,  String? imageUrl,  String? audioUrl,  FlashcardState state,  int repetitions,  int interval,  double easeFactor,  List<String> parentIds, @TimestampConverter()  DateTime? nextReviewAt, @TimestampConverter()  DateTime? lastReviewedAt)  $default,) {final _that = this;
switch (_that) {
case _CardModel():
return $default(_that.id,_that.deckId,_that.userId,_that.front,_that.back,_that.createdAt,_that.updatedAt,_that.hint,_that.imageUrl,_that.audioUrl,_that.state,_that.repetitions,_that.interval,_that.easeFactor,_that.parentIds,_that.nextReviewAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String deckId,  String userId,  String front,  String back, @TimestampConverter()  DateTime createdAt, @TimestampConverter()  DateTime updatedAt,  String? hint,  String? imageUrl,  String? audioUrl,  FlashcardState state,  int repetitions,  int interval,  double easeFactor,  List<String> parentIds, @TimestampConverter()  DateTime? nextReviewAt, @TimestampConverter()  DateTime? lastReviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _CardModel() when $default != null:
return $default(_that.id,_that.deckId,_that.userId,_that.front,_that.back,_that.createdAt,_that.updatedAt,_that.hint,_that.imageUrl,_that.audioUrl,_that.state,_that.repetitions,_that.interval,_that.easeFactor,_that.parentIds,_that.nextReviewAt,_that.lastReviewedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardModel extends CardModel {
  const _CardModel({required this.id, required this.deckId, required this.userId, required this.front, required this.back, @TimestampConverter() required this.createdAt, @TimestampConverter() required this.updatedAt, this.hint, this.imageUrl, this.audioUrl, this.state = FlashcardState.isNew, this.repetitions = 0, this.interval = 1, this.easeFactor = 2.5,  List<String> parentIds = const [], @TimestampConverter() this.nextReviewAt, @TimestampConverter() this.lastReviewedAt}): _parentIds = parentIds,super._();
  factory _CardModel.fromJson(Map<String, dynamic> json) => _$CardModelFromJson(json);

@override final  String id;
@override final  String deckId;
@override final  String userId;
@override final  String front;
@override final  String back;
@override@TimestampConverter() final  DateTime createdAt;
@override@TimestampConverter() final  DateTime updatedAt;
@override final  String? hint;
@override final  String? imageUrl;
@override final  String? audioUrl;
@override@JsonKey() final  FlashcardState state;
@override@JsonKey() final  int repetitions;
@override@JsonKey() final  int interval;
@override@JsonKey() final  double easeFactor;
 final  List<String> _parentIds;
@override@JsonKey() List<String> get parentIds {
  if (_parentIds is EqualUnmodifiableListView) return _parentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parentIds);
}

@override@TimestampConverter() final  DateTime? nextReviewAt;
@override@TimestampConverter() final  DateTime? lastReviewedAt;

/// Create a copy of CardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardModelCopyWith<_CardModel> get copyWith => __$CardModelCopyWithImpl<_CardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardModel&&(identical(other.id, id) || other.id == id)&&(identical(other.deckId, deckId) || other.deckId == deckId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.front, front) || other.front == front)&&(identical(other.back, back) || other.back == back)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.state, state) || other.state == state)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.interval, interval) || other.interval == interval)&&(identical(other.easeFactor, easeFactor) || other.easeFactor == easeFactor)&&const DeepCollectionEquality().equals(other.parentIds, _parentIds)&&(identical(other.nextReviewAt, nextReviewAt) || other.nextReviewAt == nextReviewAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,deckId,userId,front,back,createdAt,updatedAt,hint,imageUrl,audioUrl,state,repetitions,interval,easeFactor,const DeepCollectionEquality().hash(_parentIds),nextReviewAt,lastReviewedAt);
}

@override
String toString() {
    return 'CardModel(id: $id, deckId: $deckId, userId: $userId, front: $front, back: $back, createdAt: $createdAt, updatedAt: $updatedAt, hint: $hint, imageUrl: $imageUrl, audioUrl: $audioUrl, state: $state, repetitions: $repetitions, interval: $interval, easeFactor: $easeFactor, parentIds: $parentIds, nextReviewAt: $nextReviewAt, lastReviewedAt: $lastReviewedAt)';
}


}

/// @nodoc
abstract mixin class _$CardModelCopyWith<$Res> implements $CardModelCopyWith<$Res> {
  factory _$CardModelCopyWith(_CardModel value, $Res Function(_CardModel) _then) = __$CardModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String deckId, String userId, String front, String back,@TimestampConverter() DateTime createdAt,@TimestampConverter() DateTime updatedAt, String? hint, String? imageUrl, String? audioUrl, FlashcardState state, int repetitions, int interval, double easeFactor, List<String> parentIds,@TimestampConverter() DateTime? nextReviewAt,@TimestampConverter() DateTime? lastReviewedAt
});




}
/// @nodoc
class __$CardModelCopyWithImpl<$Res>
    implements _$CardModelCopyWith<$Res> {
  __$CardModelCopyWithImpl(this._self, this._then);

  final _CardModel _self;
  final $Res Function(_CardModel) _then;

/// Create a copy of CardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? deckId = null,Object? userId = null,Object? front = null,Object? back = null,Object? createdAt = null,Object? updatedAt = null,Object? hint = freezed,Object? imageUrl = freezed,Object? audioUrl = freezed,Object? state = null,Object? repetitions = null,Object? interval = null,Object? easeFactor = null,Object? parentIds = null,Object? nextReviewAt = freezed,Object? lastReviewedAt = freezed,}) {
  return _then(_CardModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,deckId: null == deckId ? _self.deckId : deckId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as String,back: null == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FlashcardState,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,interval: null == interval ? _self.interval : interval // ignore: cast_nullable_to_non_nullable
as int,easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,parentIds: null == parentIds ? _self._parentIds : parentIds // ignore: cast_nullable_to_non_nullable
as List<String>,nextReviewAt: freezed == nextReviewAt ? _self.nextReviewAt : nextReviewAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
