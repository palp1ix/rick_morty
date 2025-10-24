import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.characterRepository) : super(FavoriteState()) {
    // Important to fill initial state with real data
    loadFavorites();
  }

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

  Future<void> toggleFavorite(Character character) async {
    final favorites = List<Character>.from(state.favorites);
    final isFavorite = favorites.any((fav) => fav.id == character.id);

    try {
      if (isFavorite) {
        // Remove from local repository
        await characterRepository.removeFavoriteCharacter(character.id);
        favorites.removeWhere((fav) => fav.id == character.id);
      } else {
        // Save to local repository
        await characterRepository.saveCharacter(character: character);
        favorites.add(character);
      }
      emit(FavoriteState(favorites: favorites));
    } catch (e) {
      // Error handling
      emit(FavoriteState(favorites: state.favorites, error: e.toString()));
    }
  }
}
