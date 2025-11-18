import 'package:equatable/equatable.dart';
import 'package:rick_morty/core/usecases/usecase.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';

class DeleteFavorite implements UseCaseWithParams<void, DeleteFavoriteParams> {
  final FavoriteRepository repository;

  DeleteFavorite({required this.repository});

  @override
  ResultVoid call(DeleteFavoriteParams params) async =>
      repository.deleteFavorite(characterId: params.characterId);
}

class DeleteFavoriteParams extends Equatable {
  final String characterId;

  const DeleteFavoriteParams({required this.characterId});

  @override
  List<Object?> get props => [characterId];
}
