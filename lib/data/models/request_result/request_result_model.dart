import 'package:json_annotation/json_annotation.dart';
import 'package:rick_morty/data/models/info/info_model.dart';
import 'package:rick_morty/data/models/character/character_model.dart';
import 'package:rick_morty/domain/entities/character_page.dart';

part 'request_result_model.g.dart';

// This model needed to combine info about response and list of characters
@JsonSerializable()
class RequestResultModel {
  RequestResultModel({required this.info, required this.results});

  final InfoModel info;
  final List<CharacterModel> results;

  /// Connect the generated [_$RequestResultModelFromJson] function to the `fromJson`
  /// factory.
  factory RequestResultModel.fromJson(Map<String, dynamic> json) =>
      _$RequestResultModelFromJson(json);

  /// Connect the generated [_$InfoModelToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$RequestResultModelToJson(this);

  // Mapper to entity
  CharacterPage toEntity() {
    // Map characters
    final characterEntities = results.map((model) => model.toEntity()).toList();

    // Calculate 'hasNextPage' field
    final hasNextPage = info.next != null;

    return CharacterPage(
      characters: characterEntities,
      hasNextPage: hasNextPage,
    );
  }
}
