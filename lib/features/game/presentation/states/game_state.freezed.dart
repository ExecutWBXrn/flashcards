// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GameState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameState()';
}


}

/// @nodoc
class $GameStateCopyWith<$Res>  {
$GameStateCopyWith(GameState _, $Res Function(GameState) __);
}


/// Adds pattern-matching-related methods to [GameState].
extension GameStatePatterns on GameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GameInitial value)?  initial,TResult Function( GameLoading value)?  loading,TResult Function( GameSuccess value)?  success,TResult Function( GameError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GameInitial() when initial != null:
return initial(_that);case GameLoading() when loading != null:
return loading(_that);case GameSuccess() when success != null:
return success(_that);case GameError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GameInitial value)  initial,required TResult Function( GameLoading value)  loading,required TResult Function( GameSuccess value)  success,required TResult Function( GameError value)  error,}){
final _that = this;
switch (_that) {
case GameInitial():
return initial(_that);case GameLoading():
return loading(_that);case GameSuccess():
return success(_that);case GameError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GameInitial value)?  initial,TResult? Function( GameLoading value)?  loading,TResult? Function( GameSuccess value)?  success,TResult? Function( GameError value)?  error,}){
final _that = this;
switch (_that) {
case GameInitial() when initial != null:
return initial(_that);case GameLoading() when loading != null:
return loading(_that);case GameSuccess() when success != null:
return success(_that);case GameError() when error != null:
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
case GameInitial() when initial != null:
return initial();case GameLoading() when loading != null:
return loading(_that.message);case GameSuccess() when success != null:
return success();case GameError() when error != null:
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
case GameInitial():
return initial();case GameLoading():
return loading(_that.message);case GameSuccess():
return success();case GameError():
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
case GameInitial() when initial != null:
return initial();case GameLoading() when loading != null:
return loading(_that.message);case GameSuccess() when success != null:
return success();case GameError() when error != null:
return error(_that.error,_that.stackTrace);case _:
  return null;

}
}

}

/// @nodoc


class GameInitial implements GameState {
  const GameInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameState.initial()';
}


}




/// @nodoc


class GameLoading implements GameState {
  const GameLoading(this.message);
  

 final  String message;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameLoadingCopyWith<GameLoading> get copyWith => _$GameLoadingCopyWithImpl<GameLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameLoading&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'GameState.loading(message: $message)';
}


}

/// @nodoc
abstract mixin class $GameLoadingCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory $GameLoadingCopyWith(GameLoading value, $Res Function(GameLoading) _then) = _$GameLoadingCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$GameLoadingCopyWithImpl<$Res>
    implements $GameLoadingCopyWith<$Res> {
  _$GameLoadingCopyWithImpl(this._self, this._then);

  final GameLoading _self;
  final $Res Function(GameLoading) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(GameLoading(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GameSuccess implements GameState {
  const GameSuccess();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GameState.success()';
}


}




/// @nodoc


class GameError implements GameState {
  const GameError(this.error, this.stackTrace);
  

 final  Object error;
 final  StackTrace stackTrace;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameErrorCopyWith<GameError> get copyWith => _$GameErrorCopyWithImpl<GameError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GameError&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(error),stackTrace);
}

@override
String toString() {
    return 'GameState.error(error: $error, stackTrace: $stackTrace)';
}


}

/// @nodoc
abstract mixin class $GameErrorCopyWith<$Res> implements $GameStateCopyWith<$Res> {
  factory $GameErrorCopyWith(GameError value, $Res Function(GameError) _then) = _$GameErrorCopyWithImpl;
@useResult
$Res call({
 Object error, StackTrace stackTrace
});




}
/// @nodoc
class _$GameErrorCopyWithImpl<$Res>
    implements $GameErrorCopyWith<$Res> {
  _$GameErrorCopyWithImpl(this._self, this._then);

  final GameError _self;
  final $Res Function(GameError) _then;

/// Create a copy of GameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,Object? stackTrace = null,}) {
  return _then(GameError(
null == error ? _self.error : error ,null == stackTrace ? _self.stackTrace : stackTrace // ignore: cast_nullable_to_non_nullable
as StackTrace,
  ));
}


}

// dart format on
