import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:rick_morty/data/datasource/characters_remote_datasource.dart';
import 'package:rick_morty/data/repository/character_repository_impl.dart';
import 'package:rick_morty/domain/repository/character_reposiotry.dart';
import 'package:rick_morty/features/home/bloc/character_cubit.dart';

final sl = GetIt.instance;

Future<void> configureDependecies() async {
  // --- External ---
  sl.registerLazySingleton<Dio>(
    () => Dio(BaseOptions(baseUrl: 'https://rickandmortyapi.com/api')),
  );

  // --- Datasources ---
  sl.registerLazySingleton<CharactersRemoteDatasource>(
    () => CharactersRemoteDatasourceImpl(dio: sl()),
  );

  // --- Repositories ---
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(remoteDatasource: sl()),
  );

  // --- Blocs ---
  sl.registerFactory<CharacterCubit>(() => CharacterCubit(sl()));
}
