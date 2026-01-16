/// Base exception class for application errors
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic originalError;

  const AppException(
    this.message, {
    this.statusCode,
    this.originalError,
  });

  @override
  String toString() => message;
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, {super.originalError});
}

/// Server-related exceptions (HTTP errors)
class ServerException extends AppException {
  const ServerException(
    super.message, {
    super.statusCode,
    super.originalError,
  });
}

/// Data parsing exceptions
class ParseException extends AppException {
  const ParseException(super.message, {super.originalError});
}

/// Unknown/unexpected exceptions
class UnknownException extends AppException {
  const UnknownException(super.message, {super.originalError});
}
