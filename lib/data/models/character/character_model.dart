import 'package:json_annotation/json_annotation.dart';
import 'package:rick_morty/domain/entities/character.dart';

part 'character_model.g.dart';

@JsonSerializable()
class CharacterModel {
  CharacterModel(
    this.id,
    this.name,
    this.status,
    this.species,
    this.type,
    this.gender,
    this.origin,
    this.location,
    this.image,
    this.episode,
    this.url,
    this.created,
  );

  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final CharacterLocationModel origin;
  final CharacterLocationModel location;
  final String image;
  final List<String> episode;
  final String url;
  final DateTime created;

  /// Connect the generated [_$CharacterModelFromJson] function to the `fromJson`
  /// factory.
  factory CharacterModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterModelFromJson(json);

  /// Connect the generated [_$CharacterModelToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CharacterModelToJson(this);

  // Mapper to entity
  Character toEntity() {
    return Character(
      id: id,
      name: name,
      status: status,
      species: species,
      type: type,
      gender: gender,
      origin: origin.toEntity(),
      location: location.toEntity(),
      image: image,
      episode: episode,
      url: url,
      created: created,
    );
  }
}

@JsonSerializable()
class CharacterLocationModel {
  CharacterLocationModel({required this.name, required this.url});

  String name;
  String url;

  /// Connect the generated [_$CharacterLocationModelFromJson] function to the `fromJson`
  /// factory.
  factory CharacterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$CharacterLocationModelFromJson(json);

  /// Connect the generated [_$CharacterLocationModelToJson] function to the `toJson` method.
  Map<String, dynamic> toJson() => _$CharacterLocationModelToJson(this);

  // Mapper to entity
  CharacterLocation toEntity() {
    return CharacterLocation(name: name, url: url);
  }
}
