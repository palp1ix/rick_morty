import 'package:rick_morty/core/error/exception.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/data/datasource/characters_remote_datasource.dart';
import 'package:rick_morty/data/datasource/favorite_local_datasource.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/domain/entities/character_page.dart';
import 'package:rick_morty/domain/entities/filters.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  CharacterRepositoryImpl({
    required CharactersRemoteDatasource remoteCharacterDatasource,
    required FavoriteLocalDataSource localFavoriteDatasource,
  }) : _remoteCharacterDatasource = remoteCharacterDatasource,
       _localFavoriteDatasource = localFavoriteDatasource;

  final CharactersRemoteDatasource _remoteCharacterDatasource;
  final FavoriteLocalDataSource _localFavoriteDatasource;

  @override
  Future<Result<CharacterPage, AppException>> getCharactersPage({
    required int page,
    required Filters? filters
  }) async {
    try {
      // Fetch characters from remote repository for specific page
      final datasourceResponse = await _remoteCharacterDatasource
          .fetchCharactersPage(page: page, filters: filters);

      // Map models to entities
      final charactersPage = datasourceResponse.toEntity();

      // Return entity
      return Success(charactersPage);
    } on AppException catch (e) {
      // If an exception occured, return Failure
      return Failure(e);
    }
  }

  @override
  Future<Result<void, AppException>> saveCharacter({
    required Character character,
  }) async {
    try {
      await _localFavoriteDatasource.saveFavoriteCharacter(character);
      // Return success result without value
      return Success(null);
    } catch (e) {
      return Failure(AppException(message: e.toString()));
    }
  }

  @override
  Future<Result<List<Character>, AppException>> getFavoriteCharacters(
  ) async {
    try {
      final characters = await _localFavoriteDatasource.getFavoriteCharacters();
      // Return success result with characters
      return Success(characters);
    } catch (e) {
      return Failure(AppException(message: e.toString()));
    }
  }
  
  @override
  Future<Result<void, AppException>> removeFavoriteCharacter(int id) async {
    try {
      await _localFavoriteDatasource.removeFavoriteCharacter(id);
      // Return success result without value
      return Success(null);
    } catch (e) {
      return Failure(AppException(message: e.toString()));
    }
  }
}
