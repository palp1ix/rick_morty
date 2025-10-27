import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/shared/bloc/favorite_cubit/favorite_cubit.dart';
import 'package:rick_morty/shared/widgets/character_grid_view.dart';

@RoutePage()
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        // No need to provide 'bloc' if it's coming from a BlocProvider
        builder: (context, state) {
          // The original logic handles initial load (empty list -> shows loader)
          // and pagination load. We just pass the state down.
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                title: Text(
                  'Favorites',
                  style: TextStyle(color: theme.colorScheme.onSurface),
                ),
                surfaceTintColor: Colors.transparent,
                pinned: true,
                backgroundColor: theme.colorScheme.surface,
              ),
              CharacterGridView(
                characters: state.favoritesList,
                hasNextPage: false,
              ),
            ],
          );
        },
      ),
    );
  }
}
