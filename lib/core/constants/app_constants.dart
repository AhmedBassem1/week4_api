/// Application constants
/// Single Responsibility: Centralized constants management
class AppConstants {
  AppConstants._();

  // API endpoints
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String usersEndpoint = '$baseUrl/users';

  // App strings
  static const String appTitle = 'User Directory';
  static const String usersListTitle = 'Users';
  static const String userProfileTitle = 'User Profile';

  // Error messages
  static const String networkError =
      'Network error. Please check your internet connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String parseError = 'Failed to parse data. Please try again.';
  static const String unknownError =
      'An unknown error occurred. Please try again.';

  // UI strings
  static const String retryButton = 'Retry';
  static const String emptyUsersMessage = 'No users found.';
  static const String loadingMessage = 'Loading users...';
}
