import 'package:equatable/equatable.dart';
import 'package:rick_morty/core/usecases/usecase.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

class AddFavorite implements UseCaseWithParams<void, AddFavoriteParams> {
  final FavoriteRepository repository;

  AddFavorite({required this.repository});

  @override
  ResultVoid call(AddFavoriteParams params) async =>
      repository.addFavorite(character: params.character);
}

class AddFavoriteParams extends Equatable {
  final Character character;

  const AddFavoriteParams({required this.character});
  
  @override
  List<Object?> get props => [character];
}
