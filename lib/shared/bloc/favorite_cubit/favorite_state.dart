part of 'favorite_cubit.dart';

class FavoriteState extends Equatable {
  const FavoriteState({
    this.favoritesList = const [],
    this.favoriteIds = const {},
    this.error,
  });

  final List<Character> favoritesList;
  final Set<int> favoriteIds;
  final String? error;


  // Helper method for copying state
  FavoriteState copyWith({
    List<Character>? favoritesList,
    Set<int>? favoriteIds,
    String? error,
  }) {
    return FavoriteState(
      favoritesList: favoritesList ?? this.favoritesList,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      error: error ?? this.error, // Keep existing error if not overridden
    );
  }

  @override
  List<Object> get props => [favoritesList, favoriteIds, error ?? ""];
}
