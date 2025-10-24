import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.characterRepository) : super(FavoriteState());

  final CharacterRepository characterRepository;

  Future<void> loadFavorites() async {
    // Get result from repository
    final result = await characterRepository.getFavoriteCharacters();

    // Handle the result
    switch (result) {
      case Success(value: final favorites):
        emit(FavoriteState(favorites: favorites));
      case Failure(exception: final exception):
        emit(FavoriteState(error: exception.message));
    }
  }

  Future<void> addToFavorites({required Character character}) async {
    await characterRepository.saveCharacter(character: character);
  }
}
