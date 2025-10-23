// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestResultModel _$RequestResultModelFromJson(Map<String, dynamic> json) =>
    RequestResultModel(
      info: InfoModel.fromJson(json['info'] as Map<String, dynamic>),
      results: (json['results'] as List<dynamic>)
          .map((e) => CharacterModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RequestResultModelToJson(RequestResultModel instance) =>
    <String, dynamic>{'info': instance.info, 'results': instance.results};
