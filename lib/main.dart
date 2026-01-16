import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'data/services/user_service.dart';
import 'data/services/user_service_impl.dart';
import 'viewmodels/user_view_model.dart';
import 'views/user_list_view.dart';

void main() {
  runApp(const MyApp());
}

/// Main application widget
/// Dependency Inversion Principle: Uses dependency injection for services
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create service instance (can be replaced with mock for testing)
    // Dependency Inversion Principle: Depends on abstraction
    final UserService userService = UserServiceImpl();

    return MultiProvider(
      providers: [
        // Dependency Injection: ViewModel receives service through constructor
        ChangeNotifierProvider(
          create: (_) => UserViewModel(userService),
      ),
      ],
      child: MaterialApp(
        title: 'Week 4: API Integration',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const UserListView(),
      ),
    );
  }
}
