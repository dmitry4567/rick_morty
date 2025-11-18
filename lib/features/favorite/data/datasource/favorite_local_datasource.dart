import 'package:hive/hive.dart';
import 'package:rick_morty/core/errors/exceptions.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

abstract class FavoriteLocalDataSource {
  Future<List<Character>> getCharacters();
  Future<void> addFavorite({required Character character});
  Future<void> deleteFavorite({required String characterId});
  bool isFavorite(String characterId);
  void clearAllDB();
}

class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  final Box<Character> box;

  FavoriteLocalDataSourceImpl({required this.box});

  @override
  Future<List<Character>> getCharacters() async {
    try {
      return box.values.toList();
    } catch (e) {
      throw CacheException(message: 'Failed to get favorite characters: $e');
    }
  }

  @override
  Future<void> addFavorite({required Character character}) async {
    try {
      await box.put(character.id, character);
    } catch (e) {
      throw CacheException(message: 'Failed to add character to favorites: $e');
    }
  }

  @override
  bool isFavorite(String characterId) {
    try {
      return box.containsKey(characterId);
    } catch (e) {
      throw CacheException(
        message: 'Failed to check if character is favorite: $e',
      );
    }
  }

  @override
  Future<void> clearAllDB() async {
    try {
      await box.clear();
    } catch (e) {
      throw CacheException(message: 'Failed to clear database: $e');
    }
  }

  @override
  Future<void> deleteFavorite({required String characterId}) async {
    try {
      await box.delete(characterId);
    } catch (e) {
      throw CacheException(
        message: 'Failed to remove character from favorites: $e',
      );
    }
  }

  Future<int> getFavoritesCount() async {
    return box.length;
  }

  Future<void> close() async {
    await box.close();
  }
}
