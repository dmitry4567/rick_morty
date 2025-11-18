import 'package:graphql/client.dart';
import 'package:rick_morty/core/errors/exceptions.dart';
import 'package:rick_morty/core/errors/faulires.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';

abstract class CharacterRemoteDataSource {
  Future<List<Character>> getCharacters({required int page});
}

class CharacterRemoteDatasourceImpl implements CharacterRemoteDataSource {
  final GraphQLClient client;

  CharacterRemoteDatasourceImpl({required this.client});

  @override
  Future<List<Character>> getCharacters({required int page}) async {
    try {
      final String document =
          '''
        query Characters {
          characters(page: $page) {
            results {
              id
              name
              status
              species
              type
              gender
              image
              created
            }
          }
        }
      ''';

      final QueryOptions options = QueryOptions(
        document: gql(document),
        variables: <String, dynamic>{'page': page},
      );

      final QueryResult result = await client.query(options);

      if (result.hasException) {
        throw ApiFailure(message: "Error", statusCode: 500);
      }

      final characters = (result.data!['characters']['results'] as List)
          .map((m) => Character.fromJson(m))
          .toList();

      return characters;
    } on APIException catch (e) {
      throw ApiFailure.fromException(e);
    }
  }
}
