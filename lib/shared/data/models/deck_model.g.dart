// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeckModel _$DeckModelFromJson(Map<String, dynamic> json) => _DeckModel(
  id: json['id'] as String,
  title: json['title'] as String,
  userId: json['userId'] as String,
  updatedAt: const TimestampConverter().fromJson(json['updatedAt']),
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
  description: json['description'] as String? ?? '',
  parentId: json['parentId'] as String?,
  parentIds:
      (json['parentIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  cardsCount: (json['cardsCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$DeckModelToJson(_DeckModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'userId': instance.userId,
      'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
      'description': instance.description,
      'parentId': instance.parentId,
      'parentIds': instance.parentIds,
      'cardsCount': instance.cardsCount,
    };
