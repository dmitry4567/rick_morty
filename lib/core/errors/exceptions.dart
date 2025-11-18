import 'package:equatable/equatable.dart';
import 'package:rick_morty/core/errors/faulires.dart';

class ServerException extends Equatable implements Failure {
  const ServerException({required this.message});

  @override
  final String message;

  @override
  List<Object?> get props => [message];
}

class APIException extends ServerException {
  const APIException({required super.message, required this.statusCode});

  final int statusCode;
}

class CacheException extends ServerException {
  const CacheException({required super.message});
}

class NoInternetException extends ServerException {
  const NoInternetException() : super(message: 'No internet connection');
}
