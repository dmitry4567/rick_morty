import 'package:rick_morty/core/utils/typedefs.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

abstract class CharacterRepository {
  ResultFuture<List<Character>> getCharacters({required int page});
}