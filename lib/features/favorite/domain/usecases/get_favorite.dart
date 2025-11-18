import 'package:rick_morty/core/usecases/usecase.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/favorite/domain/repositories/favorite_repository.dart';

class GetFavorite implements UseCaseWithoutParams {
  final FavoriteRepository repository;

  GetFavorite({required this.repository});

  @override
  ResultFuture call() async => repository.getFavorite();
}
