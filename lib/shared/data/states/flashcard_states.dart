import 'package:freezed_annotation/freezed_annotation.dart';

/// State of studying.
enum FlashcardState {
  /// New card to study.
  @JsonValue('new')
  isNew,

  /// Card that is studying.
  @JsonValue('learning')
  learning,

  /// Card that is studied.
  @JsonValue('review')
  review,

  /// Card that is forgotten.
  @JsonValue('relearn')
  relearn,
}
