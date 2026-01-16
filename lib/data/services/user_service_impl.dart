import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../../core/errors/app_exceptions.dart';
import '../models/user.dart';
import 'user_service.dart';

/// Concrete implementation of UserService
/// Single Responsibility: Handles HTTP requests and JSON parsing
/// Liskov Substitution Principle: Can replace UserService without breaking code
/// Open/Closed Principle: Can be extended without modifying existing code
class UserServiceImpl implements UserService {
  final http.Client _client;
  final Duration _timeout;

  /// Constructor with dependency injection
  /// Dependency Inversion Principle: Depends on http.Client abstraction
  UserServiceImpl({
    http.Client? client,
    Duration? timeout,
  })  : _client = client ?? http.Client(),
        _timeout = timeout ?? const Duration(seconds: 10);

  @override
  Future<List<User>> fetchUsers() async {
    try {
      final response = await _client
          .get(Uri.parse(AppConstants.usersEndpoint))
          .timeout(
            _timeout,
            onTimeout: () {
              throw const NetworkException(
                'Request timeout. Please check your internet connection.',
              );
            },
          );

      // Handle non-200 status codes
      if (response.statusCode != 200) {
        throw ServerException(
          AppConstants.serverError,
          statusCode: response.statusCode,
        );
      }

      // Parse JSON response
      return _parseUsers(response.body);
    } on AppException {
      rethrow;
    } on http.ClientException catch (e) {
      // Handle network errors
      throw NetworkException(
        '${AppConstants.networkError} ${e.message}',
        originalError: e,
      );
    } catch (e) {
      // Handle any other unexpected errors
      throw UnknownException(
        '${AppConstants.unknownError} ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Parse users from JSON string
  /// Single Responsibility: Only handles JSON parsing
  List<User> _parseUsers(String jsonString) {
    try {
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      return jsonList
          .map((json) => User.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ParseException(
        AppConstants.parseError,
        originalError: e,
      );
    }
  }
}
