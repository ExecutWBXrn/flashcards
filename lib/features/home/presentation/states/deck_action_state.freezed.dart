// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'deck_action_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeckAction {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeckAction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckAction()';
}


}

/// @nodoc
class $DeckActionCopyWith<$Res>  {
$DeckActionCopyWith(DeckAction _, $Res Function(DeckAction) __);
}


/// Adds pattern-matching-related methods to [DeckAction].
extension DeckActionPatterns on DeckAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Delete value)?  delete,TResult Function( Move value)?  move,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Delete() when delete != null:
return delete(_that);case Move() when move != null:
return move(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Delete value)  delete,required TResult Function( Move value)  move,}){
final _that = this;
switch (_that) {
case Delete():
return delete(_that);case Move():
return move(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Delete value)?  delete,TResult? Function( Move value)?  move,}){
final _that = this;
switch (_that) {
case Delete() when delete != null:
return delete(_that);case Move() when move != null:
return move(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  delete,TResult Function()?  move,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Delete() when delete != null:
return delete();case Move() when move != null:
return move();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  delete,required TResult Function()  move,}) {final _that = this;
switch (_that) {
case Delete():
return delete();case Move():
return move();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  delete,TResult? Function()?  move,}) {final _that = this;
switch (_that) {
case Delete() when delete != null:
return delete();case Move() when move != null:
return move();case _:
  return null;

}
}

}

/// @nodoc


class Delete implements DeckAction {
  const Delete();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Delete);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckAction.delete()';
}


}




/// @nodoc


class Move implements DeckAction {
  const Move();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Move);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeckAction.move()';
}


}




// dart format on
