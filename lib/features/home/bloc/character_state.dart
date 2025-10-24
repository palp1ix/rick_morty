import 'package:rick_morty/domain/entities/character.dart';

class CharacterState {
  final List<Character> characters;
  final bool isLoading;
  final String? error;
  final int currentPage;
  final bool hasNextPage;

  CharacterState({
    this.characters = const [],
    this.isLoading = false,
    this.error,
    this.currentPage = 1,
    this.hasNextPage = true,
  });

  CharacterState copyWith({
    List<Character>? characters,
    bool? isLoading,
    String? error,
    int? currentPage,
    bool? hasNextPage,
  }) {
    return CharacterState(
      characters: characters ?? this.characters,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      currentPage: currentPage ?? this.currentPage,
      hasNextPage: hasNextPage ?? this.hasNextPage,
    );
  }
}