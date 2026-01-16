import '../../core/errors/app_exceptions.dart';
import '../models/user.dart';

/// Abstract interface for user service
/// Interface Segregation Principle: Small, focused interface
/// Dependency Inversion Principle: High-level modules depend on this abstraction
abstract class UserService {
  /// Fetches all users from the data source
  /// 
  /// Returns a list of [User] objects
  /// Throws [AppException] if the operation fails
  Future<List<User>> fetchUsers();
}
