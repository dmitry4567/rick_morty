import 'package:dartz/dartz.dart';
import 'package:rick_morty/core/errors/exceptions.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/favorite/data/datasource/favorite_local_datasource.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteLocalDataSource localDataSource;

  FavoriteRepositoryImpl({required this.localDataSource});

  @override
  ResultFuture<List<Character>> getFavorite() async {
    try {
      final result = await localDataSource.getCharacters();

      return Right(result);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Either<Failure, bool> isFavorite({required String characterId}) {
    return Right(localDataSource.isFavorite(characterId));
  }

  @override
  ResultVoid addFavorite({required Character character}) async {
    try {
      await localDataSource.addFavorite(character: character);

      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  ResultVoid deleteFavorite({required String characterId}) async {
    try {
      await localDataSource.deleteFavorite(characterId: characterId);

      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}
