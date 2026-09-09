
/// State of deck.
sealed class DeckState {
  const DeckState();
}

/// State loading.
class DeckLoading extends DeckState {
  /// Constructor.
  const DeckLoading(this.message);

  /// Loading error.
  final String message;
}

/// State success.
class DeckSuccess extends DeckState {
  /// Constructor.
  const DeckSuccess();
}

/// State error.
class DeckError extends DeckState {
  /// Constructor.
  const DeckError(this.error, this.stackTrace);

  /// Error.
  final Object error;

  /// StackTrace.
  final StackTrace stackTrace;
}
