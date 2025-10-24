part of 'favorite_cubit.dart';

class FavoriteState extends Equatable {
  const FavoriteState({this.favorites = const [], this.error});

  final List<Character> favorites;
  final String? error;

  @override
  List<Object> get props => [favorites, error ?? ""];
}
