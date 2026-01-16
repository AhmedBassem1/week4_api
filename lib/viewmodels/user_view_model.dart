import 'package:flutter/foundation.dart';
import '../core/errors/app_exceptions.dart';
import '../data/models/user.dart';
import '../data/services/user_service.dart';

/// ViewModel for managing user list state
/// Single Responsibility: Manages user list UI state and business logic
/// Dependency Inversion Principle: Depends on UserService abstraction, not concrete implementation
class UserViewModel extends ChangeNotifier {
  final UserService _userService;

  // State variables
  List<User> _users = [];
  bool _isLoading = false;
  AppException? _error;
  User? _selectedUser;

  /// Constructor with dependency injection
  /// Dependency Inversion Principle: Receives UserService abstraction
  UserViewModel(this._userService);

  // Getters
  List<User> get users => _users;
  bool get isLoading => _isLoading;
  AppException? get error => _error;
  User? get selectedUser => _selectedUser;
  bool get hasError => _error != null;
  bool get isEmpty => !_isLoading && _users.isEmpty && !hasError;

  /// Fetch users from the service
  /// Single Responsibility: Only handles fetching logic
  Future<void> fetchUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _users = await _userService.fetchUsers();
      _error = null;
    } on AppException catch (e) {
      _error = e;
      _users = [];
    } catch (e) {
      _error = UnknownException(
        'An unexpected error occurred: ${e.toString()}',
        originalError: e,
      );
      _users = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Retry fetching users
  Future<void> retry() async {
    await fetchUsers();
  }

  /// Set the selected user for profile view
  /// Single Responsibility: Only manages selected user state
  void selectUser(User user) {
    _selectedUser = user;
    notifyListeners();
  }

  /// Clear the selected user
  void clearSelectedUser() {
    _selectedUser = null;
    notifyListeners();
  }

  /// Clear error state
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
