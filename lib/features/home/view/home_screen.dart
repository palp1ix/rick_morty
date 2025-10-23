import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/data/datasource/remote_datasource.dart';
import 'package:rick_morty/data/repository/character_repository_impl.dart';
import 'package:rick_morty/features/home/bloc/character_cubit.dart';
import 'package:rick_morty/features/home/bloc/character_state.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Cubit for information handling and fething
  late final CharacterCubit _characterCubit;
  // Controller for handle list scrolling and pagination
  final _scrollController = ScrollController();

  @override
  void initState() {
    // FIXME: Change to context reading and DI
    // Used only for manual testing
    _characterCubit = CharacterCubit(
      CharacterRepositoryImpl(
        remoteDatasource: RemoteDatasourceImpl(
          dio: Dio(BaseOptions(baseUrl: 'https://rickandmortyapi.com/api')),
        ),
      ),
    )..fetchCharacters();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Characters'),
          Expanded(
            child: BlocBuilder<CharacterCubit, CharacterState>(
              bloc: _characterCubit,
              builder: (context, state) {
                return ListView.builder(
                  controller: _scrollController,
                  itemCount: state.hasNextPage
                      ? state.characters.length +
                            1 // +1 for loading indicator
                      : state.characters.length,
                  itemBuilder: (context, index) {
                    if (index >= state.characters.length) {
                      // We've reached the end of the list, show a loader
                      return Center(child: CircularProgressIndicator());
                    }
                    // Display character tile
                    return ListTile(title: Text(state.characters[index].name));
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
