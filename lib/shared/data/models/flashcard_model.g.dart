// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flashcard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardModel _$CardModelFromJson(Map<String, dynamic> json) => _CardModel(
  id: json['id'] as String,
  deckId: json['deckId'] as String,
  userId: json['userId'] as String,
  front: json['front'] as String,
  back: json['back'] as String,
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
  updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
  hint: json['hint'] as String?,
  imageUrl: json['imageUrl'] as String?,
  audioUrl: json['audioUrl'] as String?,
  state:
      $enumDecodeNullable(_$FlashcardStateEnumMap, json['state']) ??
      FlashcardState.isNew,
  repetitions: (json['repetitions'] as num?)?.toInt() ?? 0,
  interval: (json['interval'] as num?)?.toInt() ?? 1,
  easeFactor: (json['easeFactor'] as num?)?.toDouble() ?? 2.5,
  parentIds:
      (json['parentIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  nextReviewAt: const TimestampConverter().fromJson(json['nextReviewAt']),
  lastReviewedAt: const TimestampConverter().fromJson(json['lastReviewedAt']),
);

Map<String, dynamic> _$CardModelToJson(_CardModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deckId': instance.deckId,
      'userId': instance.userId,
      'front': instance.front,
      'back': instance.back,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
      'hint': instance.hint,
      'imageUrl': instance.imageUrl,
      'audioUrl': instance.audioUrl,
      'state': _$FlashcardStateEnumMap[instance.state]!,
      'repetitions': instance.repetitions,
      'interval': instance.interval,
      'easeFactor': instance.easeFactor,
      'parentIds': instance.parentIds,
      'nextReviewAt': _$JsonConverterToJson<Object?, DateTime>(
        instance.nextReviewAt,
        const TimestampConverter().toJson,
      ),
      'lastReviewedAt': _$JsonConverterToJson<Object?, DateTime>(
        instance.lastReviewedAt,
        const TimestampConverter().toJson,
      ),
    };

const _$FlashcardStateEnumMap = {
  FlashcardState.isNew: 'new',
  FlashcardState.learning: 'learning',
  FlashcardState.review: 'review',
  FlashcardState.relearn: 'relearn',
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
