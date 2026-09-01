// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeckModel {

 String get id; String get title; String get userId;@TimestampConverter() DateTime get updatedAt;@TimestampConverter() DateTime get createdAt; String get description; String? get parentId; List<String> get parentIds;
/// Create a copy of DeckModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckModelCopyWith<DeckModel> get copyWith => _$DeckModelCopyWithImpl<DeckModel>(this as DeckModel, _$identity);

  /// Serializes this DeckModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.description, description) || other.description == description)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&const DeepCollectionEquality().equals(other.parentIds, parentIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,userId,updatedAt,createdAt,description,parentId,const DeepCollectionEquality().hash(parentIds));

@override
String toString() {
  return 'DeckModel(id: $id, title: $title, userId: $userId, updatedAt: $updatedAt, createdAt: $createdAt, description: $description, parentId: $parentId, parentIds: $parentIds)';
}


}

/// @nodoc
abstract mixin class $DeckModelCopyWith<$Res>  {
  factory $DeckModelCopyWith(DeckModel value, $Res Function(DeckModel) _then) = _$DeckModelCopyWithImpl;
@useResult
$Res call({
 String id, String title, String userId,@TimestampConverter() DateTime updatedAt,@TimestampConverter() DateTime createdAt, String description, String? parentId, List<String> parentIds
});




}
/// @nodoc
class _$DeckModelCopyWithImpl<$Res>
    implements $DeckModelCopyWith<$Res> {
  _$DeckModelCopyWithImpl(this._self, this._then);

  final DeckModel _self;
  final $Res Function(DeckModel) _then;

/// Create a copy of DeckModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? userId = null,Object? updatedAt = null,Object? createdAt = null,Object? description = null,Object? parentId = freezed,Object? parentIds = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,parentIds: null == parentIds ? _self.parentIds : parentIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeckModel].
extension DeckModelPatterns on DeckModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeckModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeckModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeckModel value)  $default,){
final _that = this;
switch (_that) {
case _DeckModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeckModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeckModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String userId, @TimestampConverter()  DateTime updatedAt, @TimestampConverter()  DateTime createdAt,  String description,  String? parentId,  List<String> parentIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeckModel() when $default != null:
return $default(_that.id,_that.title,_that.userId,_that.updatedAt,_that.createdAt,_that.description,_that.parentId,_that.parentIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String userId, @TimestampConverter()  DateTime updatedAt, @TimestampConverter()  DateTime createdAt,  String description,  String? parentId,  List<String> parentIds)  $default,) {final _that = this;
switch (_that) {
case _DeckModel():
return $default(_that.id,_that.title,_that.userId,_that.updatedAt,_that.createdAt,_that.description,_that.parentId,_that.parentIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String userId, @TimestampConverter()  DateTime updatedAt, @TimestampConverter()  DateTime createdAt,  String description,  String? parentId,  List<String> parentIds)?  $default,) {final _that = this;
switch (_that) {
case _DeckModel() when $default != null:
return $default(_that.id,_that.title,_that.userId,_that.updatedAt,_that.createdAt,_that.description,_that.parentId,_that.parentIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeckModel extends DeckModel {
  const _DeckModel({required this.id, required this.title, required this.userId, @TimestampConverter() required this.updatedAt, @TimestampConverter() required this.createdAt, this.description = '', this.parentId, final  List<String> parentIds = const []}): _parentIds = parentIds,super._();
  factory _DeckModel.fromJson(Map<String, dynamic> json) => _$DeckModelFromJson(json);

@override final  String id;
@override final  String title;
@override final  String userId;
@override@TimestampConverter() final  DateTime updatedAt;
@override@TimestampConverter() final  DateTime createdAt;
@override@JsonKey() final  String description;
@override final  String? parentId;
 final  List<String> _parentIds;
@override@JsonKey() List<String> get parentIds {
  if (_parentIds is EqualUnmodifiableListView) return _parentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parentIds);
}


/// Create a copy of DeckModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeckModelCopyWith<_DeckModel> get copyWith => __$DeckModelCopyWithImpl<_DeckModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeckModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeckModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.description, description) || other.description == description)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&const DeepCollectionEquality().equals(other._parentIds, _parentIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,userId,updatedAt,createdAt,description,parentId,const DeepCollectionEquality().hash(_parentIds));

@override
String toString() {
  return 'DeckModel(id: $id, title: $title, userId: $userId, updatedAt: $updatedAt, createdAt: $createdAt, description: $description, parentId: $parentId, parentIds: $parentIds)';
}


}

/// @nodoc
abstract mixin class _$DeckModelCopyWith<$Res> implements $DeckModelCopyWith<$Res> {
  factory _$DeckModelCopyWith(_DeckModel value, $Res Function(_DeckModel) _then) = __$DeckModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String userId,@TimestampConverter() DateTime updatedAt,@TimestampConverter() DateTime createdAt, String description, String? parentId, List<String> parentIds
});




}
/// @nodoc
class __$DeckModelCopyWithImpl<$Res>
    implements _$DeckModelCopyWith<$Res> {
  __$DeckModelCopyWithImpl(this._self, this._then);

  final _DeckModel _self;
  final $Res Function(_DeckModel) _then;

/// Create a copy of DeckModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? userId = null,Object? updatedAt = null,Object? createdAt = null,Object? description = null,Object? parentId = freezed,Object? parentIds = null,}) {
  return _then(_DeckModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,parentIds: null == parentIds ? _self._parentIds : parentIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
