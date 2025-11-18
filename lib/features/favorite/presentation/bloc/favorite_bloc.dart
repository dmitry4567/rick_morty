import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/features/favorite/domain/usecases/add_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/delete_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/get_favorite.dart';
import 'package:rick_morty/features/favorite/domain/usecases/is_favorite.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final GetFavorite getFavorite;
  final IsFavorite isFavorite;
  final AddFavorite addFavorite;
  final DeleteFavorite deleteFavorite;

  FavoriteBloc({
    required this.getFavorite,
    required this.isFavorite,
    required this.addFavorite,
    required this.deleteFavorite,
  }) : super(FavoriteState(favorites: [])) {
    on<GetFavoriteEvent>((event, emit) async {
      try {
        final result = await getFavorite();

        result.fold(
          (error) => print(error),
          (data) => emit(state.copyWith(favorites: data)),
        );
      } catch (e) {
        print(e);
      }
    });
    on<AddFavoriteEvent>((event, emit) async {
      try {
        final result = await addFavorite(
          AddFavoriteParams(character: event.character),
        );

        result.fold((error) => print(error), (data) => add(GetFavoriteEvent()));
      } catch (e) {
        print(e);
      }
    });
    on<DeleteFavoriteEvent>((event, emit) async {
      try {
        final result = await deleteFavorite(
          DeleteFavoriteParams(characterId: event.characterId),
        );

        result.fold((error) => print(error), (data) => add(GetFavoriteEvent()));
      } catch (e) {
        print(e);
      }
    });
  }

  Either<Failure, bool> isFavoriteCharacter({required String characterId}) =>
      isFavorite(IsFavoriteParam(characterId: characterId));
}
