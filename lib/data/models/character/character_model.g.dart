// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CharacterModel _$CharacterModelFromJson(Map<String, dynamic> json) =>
    CharacterModel(
      (json['id'] as num).toInt(),
      json['name'] as String,
      json['status'] as String,
      json['species'] as String,
      json['type'] as String,
      json['gender'] as String,
      CharacterLocationModel.fromJson(json['origin'] as Map<String, dynamic>),
      CharacterLocationModel.fromJson(json['location'] as Map<String, dynamic>),
      json['image'] as String,
      (json['episode'] as List<dynamic>).map((e) => e as String).toList(),
      json['url'] as String,
      DateTime.parse(json['created'] as String),
    );

Map<String, dynamic> _$CharacterModelToJson(CharacterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'species': instance.species,
      'type': instance.type,
      'gender': instance.gender,
      'origin': instance.origin,
      'location': instance.location,
      'image': instance.image,
      'episode': instance.episode,
      'url': instance.url,
      'created': instance.created.toIso8601String(),
    };

CharacterLocationModel _$CharacterLocationModelFromJson(
  Map<String, dynamic> json,
) => CharacterLocationModel(
  name: json['name'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$CharacterLocationModelToJson(
  CharacterLocationModel instance,
) => <String, dynamic>{'name': instance.name, 'url': instance.url};
