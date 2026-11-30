// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flashcard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlashcardState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashcardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FlashcardState()';
}


}

/// @nodoc
class $FlashcardStateCopyWith<$Res>  {
$FlashcardStateCopyWith(FlashcardState _, $Res Function(FlashcardState) __);
}


/// Adds pattern-matching-related methods to [FlashcardState].
extension FlashcardStatePatterns on FlashcardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FlashcardInitial value)?  initial,TResult Function( FlashcardLoading value)?  loading,TResult Function( FlashcardSuccess value)?  success,TResult Function( FlashcardError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FlashcardInitial() when initial != null:
return initial(_that);case FlashcardLoading() when loading != null:
return loading(_that);case FlashcardSuccess() when success != null:
return success(_that);case FlashcardError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FlashcardInitial value)  initial,required TResult Function( FlashcardLoading value)  loading,required TResult Function( FlashcardSuccess value)  success,required TResult Function( FlashcardError value)  error,}){
final _that = this;
switch (_that) {
case FlashcardInitial():
return initial(_that);case FlashcardLoading():
return loading(_that);case FlashcardSuccess():
return success(_that);case FlashcardError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FlashcardInitial value)?  initial,TResult? Function( FlashcardLoading value)?  loading,TResult? Function( FlashcardSuccess value)?  success,TResult? Function( FlashcardError value)?  error,}){
final _that = this;
switch (_that) {
case FlashcardInitial() when initial != null:
return initial(_that);case FlashcardLoading() when loading != null:
return loading(_that);case FlashcardSuccess() when success != null:
return success(_that);case FlashcardError() when error != null:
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
case FlashcardInitial() when initial != null:
return initial();case FlashcardLoading() when loading != null:
return loading(_that.message);case FlashcardSuccess() when success != null:
return success();case FlashcardError() when error != null:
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
case FlashcardInitial():
return initial();case FlashcardLoading():
return loading(_that.message);case FlashcardSuccess():
return success();case FlashcardError():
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
case FlashcardInitial() when initial != null:
return initial();case FlashcardLoading() when loading != null:
return loading(_that.message);case FlashcardSuccess() when success != null:
return success();case FlashcardError() when error != null:
return error(_that.error,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class FlashcardInitial implements FlashcardState {
  const FlashcardInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashcardInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FlashcardState.initial()';
}


}




/// @nodoc


class FlashcardLoading implements FlashcardState {
  const FlashcardLoading(this.message);
  

 final  String message;

/// Create a copy of FlashcardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlashcardLoadingCopyWith<FlashcardLoading> get copyWith => _$FlashcardLoadingCopyWithImpl<FlashcardLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashcardLoading&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'FlashcardState.loading(message: $message)';
}


}

/// @nodoc
abstract mixin class $FlashcardLoadingCopyWith<$Res> implements $FlashcardStateCopyWith<$Res> {
  factory $FlashcardLoadingCopyWith(FlashcardLoading value, $Res Function(FlashcardLoading) _then) = _$FlashcardLoadingCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$FlashcardLoadingCopyWithImpl<$Res>
    implements $FlashcardLoadingCopyWith<$Res> {
  _$FlashcardLoadingCopyWithImpl(this._self, this._then);

  final FlashcardLoading _self;
  final $Res Function(FlashcardLoading) _then;

/// Create a copy of FlashcardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(FlashcardLoading(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class FlashcardSuccess implements FlashcardState {
  const FlashcardSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashcardSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'FlashcardState.success()';
}


}




/// @nodoc


class FlashcardError implements FlashcardState {
  const FlashcardError(this.error, this.stackTrace);
  

 final  Object error;
 final  StackTrace stackTrace;

/// Create a copy of FlashcardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlashcardErrorCopyWith<FlashcardError> get copyWith => _$FlashcardErrorCopyWithImpl<FlashcardError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FlashcardError&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(error),stackTrace);
}

@override
String toString() {
    return 'FlashcardState.error(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $FlashcardErrorCopyWith<$Res> implements $FlashcardStateCopyWith<$Res> {
  factory $FlashcardErrorCopyWith(FlashcardError value, $Res Function(FlashcardError) _then) = _$FlashcardErrorCopyWithImpl;
@useResult
$Res call({
 Object error, StackTrace stackTrace
});




}
/// @nodoc
class _$FlashcardErrorCopyWithImpl<$Res>
    implements $FlashcardErrorCopyWith<$Res> {
  _$FlashcardErrorCopyWithImpl(this._self, this._then);

  final FlashcardError _self;
  final $Res Function(FlashcardError) _then;

/// Create a copy of FlashcardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = null,}) {
  return _then(FlashcardError(
null == error ? _self.error : error ,null == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace,
  ));
}


}

// dart format on
