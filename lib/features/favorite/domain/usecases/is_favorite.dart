import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';

class IsFavorite {
  const IsFavorite({required this.repository});

  final FavoriteRepository repository;

  Either<Failure, bool> call(IsFavoriteParam params) =>
      repository.isFavorite(characterId: params.characterId);
}

class IsFavoriteParam extends Equatable {
  final String characterId;

  const IsFavoriteParam({required this.characterId});

  @override
  List<Object?> get props => [characterId];
}
