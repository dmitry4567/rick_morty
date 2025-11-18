import 'package:rick_morty/core/usecases/usecase.dart';
import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';
import 'package:rick_morty/features/home/domain/repositories/character_repository.dart';

class GetCharacters
    implements UseCaseWithParams<List<Character>, GetCharactersParams> {
  final CharacterRepository repository;

  const GetCharacters({required this.repository});

  @override
  ResultFuture<List<Character>> call(GetCharactersParams params) async {
    return await repository.getCharacters(page: params.page);
  }
}

class GetCharactersParams {
  final int page;

  const GetCharactersParams({required this.page});
}
