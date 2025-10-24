import 'package:equatable/equatable.dart';

/// Class representing a character from Rick and Morty
/// with all relevant details.
class Character extends Equatable {
  const Character({
    required this.id,
    required this.name,
    this.isFavorite = false,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.origin,
    required this.location,
    required this.image,
    required this.episode,
    required this.url,
    required this.created,
  });

  final int id;
  final String name;
  final bool isFavorite;
  final String status;
  final String species;
  final String type;
  final String gender;
  final CharacterLocation origin;
  final CharacterLocation location;
  final String image;
  final List<String> episode;
  final String url;
  final DateTime created;

  @override
  List<Object?> get props => [id];
}

/// Class representing a location associated with a character.
/// Includes the name and URL of the location.
class CharacterLocation {
  CharacterLocation({required this.name, required this.url});

  String name;
  String url;
}
