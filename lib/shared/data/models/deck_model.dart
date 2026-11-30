import 'package:flashcards/shared/data/converters/timestamp_convertor.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_model.freezed.dart';
part 'deck_model.g.dart';

/// Deck model.
@freezed
abstract class DeckModel with _$DeckModel {
  /// Constructor of [DeckModel].
  const factory DeckModel({
    required String id,
    required String title,
    required String userId,
    @TimestampConverter() required DateTime updatedAt,
    @TimestampConverter() required DateTime createdAt,
    @Default('') String description,
    String? parentId,
    @Default([]) List<String> parentIds,
    @Default(0) int cardsCount,
  }) = _DeckModel;

  /// Convert to [DeckModel].
  factory DeckModel.fromEntity(DeckEntity entity) => DeckModel(
    id: entity.id,
    userId: entity.userId,
    title: entity.title,
    description: entity.description,
    parentId: entity.parentId,
    parentIds: entity.parentIds.toList(),
    updatedAt: entity.updatedAt,
    createdAt: entity.createdAt,
    cardsCount: entity.cardsCount,
  );

  const DeckModel._();

  /// From json method.
  factory DeckModel.fromJson(Map<String, Object?> json) =>
      _$DeckModelFromJson(json);

  /// Convert to [DeckEntity].
  DeckEntity toEntity() => DeckEntity(
    id: id,
    title: title,
    description: description,
    parentId: parentId,
    parentIds: parentIds.toSet(),
    userId: userId,
    updatedAt: updatedAt,
    createdAt: createdAt,
    cardsCount: cardsCount,
  );
}
