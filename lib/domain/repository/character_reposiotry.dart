// Interface for rick and morty's persons
import 'package:rick_morty/core/error/exception.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/domain/models/character_page.dart';

abstract interface class CharacterRepository {
  Future<Result<CharacterPage, AppException>> getCharactersPage({required int page});
}
