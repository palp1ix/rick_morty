// Interface for rick and morty's persons
import 'package:rick_morty/core/error/exception.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/domain/entities/character_page.dart';
import 'package:rick_morty/domain/entities/filters.dart';

abstract interface class CharacterRepository {
  Future<Result<CharacterPage, AppException>> getCharactersPage({
    required int page,
    required Filters? filters
  });
  Future<Result<void, AppException>> saveCharacter({
    required Character character,
  });

  // Method to get list of favorite characters
  Future<Result<List<Character>, AppException>> getFavoriteCharacters();

  // Method to remove favorite character by id
  Future<Result<void, AppException>> removeFavoriteCharacter(int id);
}
