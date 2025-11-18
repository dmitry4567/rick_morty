import 'package:dartz/dartz.dart';
import 'package:rick_morty/core/errors/exceptions.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/core/network/network_info.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/home/data/datasource/character_local_datasource.dart';
import 'package:rick_morty/features/home/data/datasource/character_remote_datasource.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';
import 'package:rick_morty/features/home/domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final CharacterRemoteDataSource remoteDataSource;
  final CharacterLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  CharacterRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  ResultFuture<List<Character>> getCharacters({required int page}) async {
    if (!await networkInfo.isConnected) {
      try {
        final results = await localDataSource.getCachedCharacters(page: page);

        return Right(results);
      } on CacheException catch (e) {
        return Left(CacheFailure(message: e.message));
      }
    }

    try {
      print("internet");
      final results = await remoteDataSource.getCharacters(page: page);

      if (results.isNotEmpty) {
        await localDataSource.addCharacters(page: page, characters: results);
      }

      return Right(results);
    } on APIException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }
}
