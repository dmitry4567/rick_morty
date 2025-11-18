import 'package:graphql/client.dart';

class ApiClient {
  final GraphQLClient client;

  ApiClient({required this.client});

  Future<QueryResult> query({required QueryOptions options}) async {
    return client.query(options);
  }
}
