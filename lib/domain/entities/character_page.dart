import 'package:equatable/equatable.dart';
import 'package:rick_morty/domain/entities/character.dart';

class CharacterPage extends Equatable {
  const CharacterPage({required this.characters, required this.hasNextPage});

  final List<Character> characters;
  final bool hasNextPage;


  @override
  List<Object?> get props => [characters, hasNextPage];
}
