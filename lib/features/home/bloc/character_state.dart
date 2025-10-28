import 'package:equatable/equatable.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/domain/entities/filters.dart';

class CharacterState extends Equatable{
  final List<Character> characters;
  final bool isLoading;
  final String? error;
  final Filters? filters;
  final int currentPage;
  final bool hasNextPage;

  const CharacterState({
    this.characters = const [],
    this.isLoading = false,
    this.filters = const Filters(),
    this.error,
    this.currentPage = 1,
    this.hasNextPage = true,
  });

  CharacterState copyWith({
    List<Character>? characters,
    bool? isLoading,
    String? error,
    Filters? filters,
    int? currentPage,
    bool? hasNextPage,
  }) {
    return CharacterState(
      characters: characters ?? this.characters,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      filters: filters ?? this.filters,
      currentPage: currentPage ?? this.currentPage,
      hasNextPage: hasNextPage ?? this.hasNextPage,
    );
  }
  
  @override
  List<Object?> get props => [
    characters,
    isLoading,
    error,
    filters,
    currentPage,
    hasNextPage,
  ];
}
