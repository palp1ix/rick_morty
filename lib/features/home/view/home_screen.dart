import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/features/home/bloc/character_cubit.dart';
import 'package:rick_morty/features/home/bloc/character_state.dart';
import 'package:rick_morty/features/home/widgets/character_card.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controller for handling list scrolling and pagination
  final _scrollController = ScrollController();
  late final CharacterCubit _cubit;

  @override
  void initState() {
    super.initState();
    // Read the cubit from the context (provided by BlocProvider higher up)
    _cubit = context.read<CharacterCubit>();

    // Fetch initial data only if the list is empty
    if (_cubit.state.characters.isEmpty) {
      _cubit.fetchCharacters();
    }

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  /// Pagination scroll listener
  void _onScroll() {
    // Check if we're near the bottom and have more pages
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        _cubit.state.hasNextPage) {
      // Access the cubit safely and fetch more data
      // The cubit itself should prevent duplicate requests if one is already loading
      _cubit.fetchCharacters();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocBuilder<CharacterCubit, CharacterState>(
        // No need to provide 'bloc' if it's coming from a BlocProvider
        builder: (context, state) {
          // The original logic handles initial load (empty list -> shows loader)
          // and pagination load. We just pass the state down.
          return CustomScrollView(
            controller: _scrollController,

            slivers: [
              SliverAppBar(
                title: Text(
                  'Characters',
                  style: TextStyle(color: theme.colorScheme.onSurface),
                ),
                surfaceTintColor: Colors.transparent,
                pinned: true,
                backgroundColor: theme.colorScheme.surface,
              ),
              _CharacterGridView(
                characters: state.characters,
                hasNextPage: state.hasNextPage,
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Displays the grid of characters and handles the pagination loader
class _CharacterGridView extends StatelessWidget {
  const _CharacterGridView({
    required this.characters,
    required this.hasNextPage,
  });

  final List<Character> characters;
  final bool hasNextPage;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220.0, // Optimized for the new card design
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 0.63, // Adjust for a slightly taller card
      ),
      itemCount: hasNextPage
          ? characters.length +
                1 // +1 for loading indicator
          : characters.length,
      itemBuilder: (context, index) {
        if (index >= characters.length) {
          // Reached end of list, show pagination loader
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        // Display character tile
        return CharacterCard(character: characters[index]);
      },
    );
  }
}
