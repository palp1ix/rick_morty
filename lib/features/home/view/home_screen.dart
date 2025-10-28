import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/domain/entities/filters.dart';
import 'package:rick_morty/features/home/bloc/character_cubit.dart';
import 'package:rick_morty/features/home/bloc/character_state.dart';
import 'package:rick_morty/features/home/widgets/filter_bottom_sheet.dart';
import 'package:rick_morty/shared/widgets/character_grid_view.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controller for handling list scrolling and pagination
  final _scrollController = ScrollController();
  Filters _currentFilters = const Filters();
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
      _cubit.fetchCharacters(filters: _currentFilters);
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
                actions: [
                  IconButton(
                    icon: Icon(
                      Icons.filter_list,
                      color: theme.colorScheme.onSurface,
                    ),
                    onPressed: () => _onFilterTapped(context),
                  ),
                ],
                surfaceTintColor: Colors.transparent,
                pinned: true,
                backgroundColor: theme.colorScheme.surface,
              ),
              CharacterGridView(
                characters: state.characters,
                hasNextPage: state.hasNextPage,
              ),
            ],
          );
        },
      ),
    );
  }

  void _onFilterTapped(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        initialFilters: _currentFilters,
        onApply: (filters) {
          _currentFilters = filters;
          _cubit.fetchCharacters(filters: filters);
        },
      ),
    );
  }
}



