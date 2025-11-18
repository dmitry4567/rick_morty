import 'package:hive_flutter/hive_flutter.dart';
import 'package:rick_morty/core/errors/exceptions.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

abstract class CharacterLocalDataSource {
  Future<List<Character>> getCachedCharacters({required int page});
  Future<void> addCharacters({
    required int page,
    required List<Character> characters,
  });
}

class CharacterLocalDataSourceImpl implements CharacterLocalDataSource {
  final Box<Character> box;

  CharacterLocalDataSourceImpl({required this.box});

  @override
  Future<List<Character>> getCachedCharacters({required int page}) async {
    try {
      final characters = box.values.toList();
      characters.sort((a, b) => a.created.compareTo(b.created));

      return characters;
    } on APIException catch (e) {
      throw ApiFailure.fromException(e);
    }
  }

  @override
  Future<void> addCharacters({
    required int page,
    required List<Character> characters,
  }) async {
    try {
      box.clear();

      for (final character in characters) {
        await box.put(character.id, character);
      }
    } on CacheException catch (e) {
      throw CacheFailure(message: e.message);
    }
  }
}
