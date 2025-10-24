import 'package:rick_morty/core/error/exception.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/data/datasource/characters_remote_datasource.dart';
import 'package:rick_morty/domain/models/character_page.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  CharacterRepositoryImpl({
    required CharactersRemoteDatasource remoteDatasource,
  }) : _remoteDatasource = remoteDatasource;

  final CharactersRemoteDatasource _remoteDatasource;

  @override
  Future<Result<CharacterPage, AppException>> getCharactersPage({
    required int page,
  }) async {
    try {
      // Fetch characters from remote repository for specific page
      final datasourceResponse = await _remoteDatasource.fetchCharactersPage(
        page: page,
      );

      // Map models to entities
      final charactersPage = datasourceResponse.toEntity();

      // Return entity
      return Success(charactersPage);
    } on AppException catch (e) {
      // If an exception occured, return Failure
      return Failure(e);
    }
  }
}
