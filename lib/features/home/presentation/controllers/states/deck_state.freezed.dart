// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeckState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckState()';
}


}

/// @nodoc
class $DeckStateCopyWith<$Res>  {
$DeckStateCopyWith(DeckState _, $Res Function(DeckState) __);
}


/// Adds pattern-matching-related methods to [DeckState].
extension DeckStatePatterns on DeckState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeckInitial value)?  initial,TResult Function( DeckLoading value)?  loading,TResult Function( DeckSuccess value)?  success,TResult Function( DeckError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeckInitial() when initial != null:
return initial(_that);case DeckLoading() when loading != null:
return loading(_that);case DeckSuccess() when success != null:
return success(_that);case DeckError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeckInitial value)  initial,required TResult Function( DeckLoading value)  loading,required TResult Function( DeckSuccess value)  success,required TResult Function( DeckError value)  error,}){
final _that = this;
switch (_that) {
case DeckInitial():
return initial(_that);case DeckLoading():
return loading(_that);case DeckSuccess():
return success(_that);case DeckError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeckInitial value)?  initial,TResult? Function( DeckLoading value)?  loading,TResult? Function( DeckSuccess value)?  success,TResult? Function( DeckError value)?  error,}){
final _that = this;
switch (_that) {
case DeckInitial() when initial != null:
return initial(_that);case DeckLoading() when loading != null:
return loading(_that);case DeckSuccess() when success != null:
return success(_that);case DeckError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String message)?  loading,TResult Function()?  success,TResult Function( Object error,  StackTrace stackTrace)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeckInitial() when initial != null:
return initial();case DeckLoading() when loading != null:
return loading(_that.message);case DeckSuccess() when success != null:
return success();case DeckError() when error != null:
return error(_that.error,_that.stackTrace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String message)  loading,required TResult Function()  success,required TResult Function( Object error,  StackTrace stackTrace)  error,}) {final _that = this;
switch (_that) {
case DeckInitial():
return initial();case DeckLoading():
return loading(_that.message);case DeckSuccess():
return success();case DeckError():
return error(_that.error,_that.stackTrace);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String message)?  loading,TResult? Function()?  success,TResult? Function( Object error,  StackTrace stackTrace)?  error,}) {final _that = this;
switch (_that) {
case DeckInitial() when initial != null:
return initial();case DeckLoading() when loading != null:
return loading(_that.message);case DeckSuccess() when success != null:
return success();case DeckError() when error != null:
return error(_that.error,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class DeckInitial implements DeckState {
  const DeckInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckState.initial()';
}


}




/// @nodoc


class DeckLoading implements DeckState {
  const DeckLoading(this.message);
  

 final  String message;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckLoadingCopyWith<DeckLoading> get copyWith => _$DeckLoadingCopyWithImpl<DeckLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckLoading&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'DeckState.loading(message: $message)';
}


}

/// @nodoc
abstract mixin class $DeckLoadingCopyWith<$Res> implements $DeckStateCopyWith<$Res> {
  factory $DeckLoadingCopyWith(DeckLoading value, $Res Function(DeckLoading) _then) = _$DeckLoadingCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DeckLoadingCopyWithImpl<$Res>
    implements $DeckLoadingCopyWith<$Res> {
  _$DeckLoadingCopyWithImpl(this._self, this._then);

  final DeckLoading _self;
  final $Res Function(DeckLoading) _then;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(DeckLoading(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DeckSuccess implements DeckState {
  const DeckSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckState.success()';
}


}




/// @nodoc


class DeckError implements DeckState {
  const DeckError(this.error, this.stackTrace);
  

 final  Object error;
 final  StackTrace stackTrace;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeckErrorCopyWith<DeckError> get copyWith => _$DeckErrorCopyWithImpl<DeckError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckError&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(error),stackTrace);
}

@override
String toString() {
    return 'DeckState.error(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $DeckErrorCopyWith<$Res> implements $DeckStateCopyWith<$Res> {
  factory $DeckErrorCopyWith(DeckError value, $Res Function(DeckError) _then) = _$DeckErrorCopyWithImpl;
@useResult
$Res call({
 Object error, StackTrace stackTrace
});




}
/// @nodoc
class _$DeckErrorCopyWithImpl<$Res>
    implements $DeckErrorCopyWith<$Res> {
  _$DeckErrorCopyWithImpl(this._self, this._then);

  final DeckError _self;
  final $Res Function(DeckError) _then;

/// Create a copy of DeckState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = null,}) {
  return _then(DeckError(
null == error ? _self.error : error ,null == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace,
  ));
}


}

// dart format on
