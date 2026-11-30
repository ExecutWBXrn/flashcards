// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_move_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeckMoveEntity {

 List<DeckEntity> get currentDecks; DeckMoveEntity? get previousDecks;
/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckMoveEntityCopyWith<DeckMoveEntity> get copyWith => _$DeckMoveEntityCopyWithImpl<DeckMoveEntity>(this as DeckMoveEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeckMoveEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckMoveEntity&&const DeepCollectionEquality().equals(other.currentDecks, _this.currentDecks)&&(identical(other.previousDecks, _this.previousDecks) || other.previousDecks == _this.previousDecks));
}


@override
int get hashCode {
  final _this = this as DeckMoveEntity;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.currentDecks),_this.previousDecks);
}

@override
String toString() {
  final _this = this as DeckMoveEntity;
  return 'DeckMoveEntity(currentDecks: ${_this.currentDecks}, previousDecks: ${_this.previousDecks})';
}


}

/// @nodoc
abstract mixin class $DeckMoveEntityCopyWith<$Res>  {
  factory $DeckMoveEntityCopyWith(DeckMoveEntity value, $Res Function(DeckMoveEntity) _then) = _$DeckMoveEntityCopyWithImpl;
@useResult
$Res call({
 List<DeckEntity> currentDecks, DeckMoveEntity? previousDecks
});


$DeckMoveEntityCopyWith<$Res>? get previousDecks;

}
/// @nodoc
class _$DeckMoveEntityCopyWithImpl<$Res>
    implements $DeckMoveEntityCopyWith<$Res> {
  _$DeckMoveEntityCopyWithImpl(this._self, this._then);

  final DeckMoveEntity _self;
  final $Res Function(DeckMoveEntity) _then;

/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentDecks = null,Object? previousDecks = freezed,}) {
  return _then(DeckMoveEntity(
currentDecks: null == currentDecks ? _self.currentDecks : currentDecks // ignore: cast_nullable_to_non_nullable
as List<DeckEntity>,previousDecks: freezed == previousDecks ? _self.previousDecks : previousDecks // ignore: cast_nullable_to_non_nullable
as DeckMoveEntity?,
  ));
}
/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckMoveEntityCopyWith<$Res>? get previousDecks {
    if (_self.previousDecks == null) {
    return null;
  }

  return $DeckMoveEntityCopyWith<$Res>(_self.previousDecks!, (value) {
    return _then(_self.copyWith(previousDecks: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeckMoveEntity].
extension DeckMoveEntityPatterns on DeckMoveEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeckMoveEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeckMoveEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeckMoveEntity value)  $default,){
final _that = this;
switch (_that) {
case _DeckMoveEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeckMoveEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DeckMoveEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DeckEntity> currentDecks,  DeckMoveEntity? previousDecks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeckMoveEntity() when $default != null:
return $default(_that.currentDecks,_that.previousDecks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DeckEntity> currentDecks,  DeckMoveEntity? previousDecks)  $default,) {final _that = this;
switch (_that) {
case _DeckMoveEntity():
return $default(_that.currentDecks,_that.previousDecks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DeckEntity> currentDecks,  DeckMoveEntity? previousDecks)?  $default,) {final _that = this;
switch (_that) {
case _DeckMoveEntity() when $default != null:
return $default(_that.currentDecks,_that.previousDecks);case _:
  return null;

}
}

}

/// @nodoc


class _DeckMoveEntity implements DeckMoveEntity {
  const _DeckMoveEntity({required  List<DeckEntity> currentDecks, this.previousDecks}): _currentDecks = currentDecks;
  

 final  List<DeckEntity> _currentDecks;
@override List<DeckEntity> get currentDecks {
  if (_currentDecks is EqualUnmodifiableListView) return _currentDecks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_currentDecks);
}

@override final  DeckMoveEntity? previousDecks;

/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeckMoveEntityCopyWith<_DeckMoveEntity> get copyWith => __$DeckMoveEntityCopyWithImpl<_DeckMoveEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeckMoveEntity&&const DeepCollectionEquality().equals(other.currentDecks, _currentDecks)&&(identical(other.previousDecks, previousDecks) || other.previousDecks == previousDecks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_currentDecks),previousDecks);
}

@override
String toString() {
    return 'DeckMoveEntity(currentDecks: $currentDecks, previousDecks: $previousDecks)';
}


}

/// @nodoc
abstract mixin class _$DeckMoveEntityCopyWith<$Res> implements $DeckMoveEntityCopyWith<$Res> {
  factory _$DeckMoveEntityCopyWith(_DeckMoveEntity value, $Res Function(_DeckMoveEntity) _then) = __$DeckMoveEntityCopyWithImpl;
@override @useResult
$Res call({
 List<DeckEntity> currentDecks, DeckMoveEntity? previousDecks
});


@override $DeckMoveEntityCopyWith<$Res>? get previousDecks;

}
/// @nodoc
class __$DeckMoveEntityCopyWithImpl<$Res>
    implements _$DeckMoveEntityCopyWith<$Res> {
  __$DeckMoveEntityCopyWithImpl(this._self, this._then);

  final _DeckMoveEntity _self;
  final $Res Function(_DeckMoveEntity) _then;

/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentDecks = null,Object? previousDecks = freezed,}) {
  return _then(_DeckMoveEntity(
currentDecks: null == currentDecks ? _self._currentDecks : currentDecks // ignore: cast_nullable_to_non_nullable
as List<DeckEntity>,previousDecks: freezed == previousDecks ? _self.previousDecks : previousDecks // ignore: cast_nullable_to_non_nullable
as DeckMoveEntity?,
  ));
}

/// Create a copy of DeckMoveEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeckMoveEntityCopyWith<$Res>? get previousDecks {
    if (_self.previousDecks == null) {
    return null;
  }

  return $DeckMoveEntityCopyWith<$Res>(_self.previousDecks!, (value) {
    return _then(_self.copyWith(previousDecks: value));
  });
}
}

// dart format on
