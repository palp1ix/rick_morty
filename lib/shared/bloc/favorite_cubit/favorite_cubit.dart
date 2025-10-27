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
    final result = await characterRepository.getFavoriteCharacters();

    switch (result) {
      case Success(value: final favorites):
        // Create both the list and the set of IDs
        final favoriteIds = favorites.map((char) => char.id).toSet();
        emit(state.copyWith(favoritesList: favorites, favoriteIds: favoriteIds, error: null)); // Clear error on success
      case Failure(exception: final exception):
        emit(state.copyWith(error: exception.message));
    }
  }

Future<void> toggleFavorite(Character character) async {
    final currentList = List<Character>.from(state.favoritesList);
    final currentIds = Set<int>.from(state.favoriteIds);
    final isFavorite = currentIds.contains(character.id);

    try {
      if (isFavorite) {
        await characterRepository.removeFavoriteCharacter(character.id);
        currentList.removeWhere((fav) => fav.id == character.id);
        currentIds.remove(character.id);
      } else {
        await characterRepository.saveCharacter(character: character);
        currentList.add(character); // Consider sorting or adding to the beginning if needed
        currentIds.add(character.id);
      }
      // Emit the new state with updated list and set, clear error
      emit(state.copyWith(favoritesList: currentList, favoriteIds: currentIds, error: null));
    } catch (e) {
      // Emit state with error, keeping previous favorites
       emit(state.copyWith(error: e.toString()));
    }
  }
}
