import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/utils/result.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';

import 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterRepository _repository;

  CharacterCubit(this._repository) : super(CharacterState());

  // Function for fetching characters
  Future<void> fetchCharacters() async {
    // Guard against concurrent requests
    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true));

    final result = await _repository.getCharactersPage(
      page: state.currentPage,
    );

    switch (result) {
      case Success(value: final characterPage):
              emit(
                state.copyWith(
                  // Add new characters to the existing list
                  characters: List.of(state.characters)..addAll(characterPage.characters),
                  currentPage: state.currentPage + 1,
                  hasNextPage: characterPage.hasNextPage,
                  isLoading: false,
                ),
              );

      case Failure(exception: final e):
            emit(state.copyWith(error: e.toString(), isLoading: false));
    }

  }
}
