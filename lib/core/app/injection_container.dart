import 'package:get_it/get_it.dart';
import 'package:graphql/client.dart';
import 'package:rick_morty/core/api/api_client.dart';
import 'package:rick_morty/core/constants/app_constants.dart';
import 'package:rick_morty/core/network/network_info.dart';
import 'package:rick_morty/core/router/app_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rick_morty/core/theme/theme_provider.dart';
import 'package:rick_morty/features/favorite/data/datasource/favorite_local_datasource.dart';
import 'package:rick_morty/features/favorite/data/repositories/favorite_repository_impl.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';
import 'package:rick_morty/features/favorite/domain/usecases/add_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/delete_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/get_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/is_favorite.dart';
import 'package:rick_morty/features/favorite/presentation/bloc/favorite_bloc.dart';
import 'package:rick_morty/features/home/data/datasource/character_local_datasource.dart';
import 'package:rick_morty/features/home/data/datasource/character_remote_datasource.dart';
import 'package:rick_morty/features/home/data/repositories/character_repository_impl.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';
import 'package:rick_morty/features/home/domain/repositories/character_repository.dart';
import 'package:rick_morty/features/home/domain/usecases/get_characters.dart';
import 'package:rick_morty/features/home/presentation/bloc/home_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => ThemeProvider());

  final router = AppRouter();
  sl.registerLazySingleton(() => router);

  await Hive.initFlutter();

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  sl.registerLazySingleton(
    () => GraphQLClient(
      link: HttpLink(AppConstants.baseIp),
      cache: GraphQLCache(),
    ),
  );

  sl.registerLazySingleton(() => ApiClient(client: sl<GraphQLClient>()));

  await home();
  await favorite();
}

Future<void> home() async {
  // Hive
  Hive.registerAdapter(CharacterAdapter());
  final boxCharacter = await Hive.openBox<Character>("character");
  // boxCharacter.clear();
  sl.registerSingleton<Box<Character>>(boxCharacter, instanceName: "character");

  // Datasource
  sl.registerLazySingleton<CharacterRemoteDataSource>(
    () => CharacterRemoteDatasourceImpl(client: sl()),
  );
  sl.registerLazySingleton<CharacterLocalDataSource>(
    () => CharacterLocalDataSourceImpl(
      box: sl<Box<Character>>(instanceName: "character"),
    ),
  );

  // Repository
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCharacters(repository: sl()));

  // Blocs
  sl.registerLazySingleton(() => HomeBloc(getCharacters: sl()));
}

Future<void> favorite() async {
  // Hive
  final boxCharacter = await Hive.openBox<Character>("favorite");
  // boxCharacter.clear();
  sl.registerSingleton<Box<Character>>(boxCharacter, instanceName: "favorite");

  // Datasource
  sl.registerLazySingleton<FavoriteLocalDataSource>(
    () => FavoriteLocalDataSourceImpl(
      box: sl<Box<Character>>(instanceName: "favorite"),
    ),
  );

  // Repository
  sl.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(localDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetFavorite(repository: sl()));
  sl.registerLazySingleton(() => IsFavorite(repository: sl()));
  sl.registerLazySingleton(() => AddFavorite(repository: sl()));
  sl.registerLazySingleton(() => DeleteFavorite(repository: sl()));

  // Blocs
  sl.registerLazySingleton(
    () => FavoriteBloc(
      getFavorite: sl(),
      isFavorite: sl(),
      addFavorite: sl(),
      deleteFavorite: sl(),
    ),
  );
}
