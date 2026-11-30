import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_entity.freezed.dart';

/// Deck entity.
@freezed
abstract class DeckEntity with _$DeckEntity {
  /// Constructor of [DeckEntity].
  const factory DeckEntity({
    required String id,
    required String title,
    required String userId,
    required DateTime updatedAt,
    required DateTime createdAt,
    @Default('') String description,
    String? parentId,
    @Default({}) Set<String> parentIds,
    @Default(0) int cardsCount,
  }) = _DeckEntity;
}
