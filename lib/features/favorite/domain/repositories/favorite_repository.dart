import 'package:dartz/dartz.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

abstract class FavoriteRepository {
  ResultFuture<List<Character>> getFavorite();
  ResultVoid addFavorite({required Character character});
  ResultVoid deleteFavorite({required String characterId});
  Either<Failure, bool> isFavorite({required String characterId});
}
