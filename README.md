# Week 4: API Integration and Networking - Production Edition

A production-quality Flutter application demonstrating API integration, networking, MVVM architecture, SOLID principles, and beautiful Material 3 UI with zero layout exceptions.

## 📱 Features

- **User List Screen**: Modern, animated list of users with gradient app bar
  - Skeleton loading animations
  - Fade-in list item animations
  - Profile avatars with gradient borders
  - Pull-to-refresh functionality
  - Safe hit testing (no layout exceptions)
  - Smooth navigation to user profiles

- **User Profile Screen**: Elegant profile view with hero animations
  - Hero animation for profile image
  - Card-based information layout
  - Gradient app bar
  - Beautiful spacing and typography
  - Safe layout constraints

- **State Management**: 
  - Loading states with animated skeletons
  - Error handling with styled error widgets
  - Empty state handling
  - Smooth state transitions

- **Error Handling**:
  - Network error detection
  - HTTP status code handling
  - JSON parsing error handling
  - User-friendly error messages with retry

## 🏗️ Architecture

This project follows **MVVM (Model-View-ViewModel)** architecture with **SOLID principles** strictly applied.

### Project Structure

```
lib/
├── core/                    # Core functionality and shared resources
│   ├── theme/              # Design system
│   │   ├── app_colors.dart      # Color palette
│   │   ├── app_text_styles.dart # Typography system
│   │   └── app_theme.dart       # Theme configuration
│   ├── errors/             # Exception handling
│   │   └── app_exceptions.dart  # Custom exceptions
│   ├── widgets/            # Reusable core widgets
│   │   ├── app_loader.dart      # Loading widgets with animations
│   │   └── app_error_widget.dart # Error display widget
│   └── constants/          # App-wide constants
│       └── app_constants.dart
│
├── data/                   # Data layer
│   ├── models/             # Data models
│   │   └── user.dart
│   └── services/           # Data services (SOLID abstractions)
│       ├── user_service.dart      # Abstract interface
│       └── user_service_impl.dart # Concrete implementation
│
├── viewmodels/             # Business logic layer
│   └── user_view_model.dart
│
├── views/                  # UI layer
│   ├── user_list_view.dart
│   └── user_profile_view.dart
│
└── main.dart               # App entry point
```

## 🎯 SOLID Principles Implementation

### S — Single Responsibility Principle

Each class has one clear, well-defined responsibility:

- **`User` Model**: Only handles user data structure and JSON serialization
- **`UserService` Interface**: Defines contract for fetching users
- **`UserServiceImpl`**: Only handles HTTP requests and JSON parsing
- **`UserViewModel`**: Only manages UI state and business logic
- **`UserListView`**: Only handles UI rendering
- **`AppLoader`**: Only displays loading state
- **`AppErrorWidget`**: Only displays error state

### O — Open/Closed Principle

Classes are open for extension but closed for modification:

- **`UserService` Interface**: Can be extended with new implementations (e.g., `MockUserService`, `CachedUserService`) without modifying existing code
- **`AppTheme`**: Theme can be extended with dark mode without modifying existing theme

### L — Liskov Substitution Principle

Implementations can replace their abstractions without breaking the app:

- **`UserServiceImpl`** can replace **`UserService`** anywhere in the codebase
- Any implementation of `UserService` works seamlessly with `UserViewModel`

### I — Interface Segregation Principle

Interfaces are small and focused:

- **`UserService`** has only one method: `fetchUsers()`
- No client is forced to depend on methods it doesn't use

### D — Dependency Inversion Principle

High-level modules depend on abstractions, not concrete implementations:

- **`UserViewModel`** depends on **`UserService`** (abstraction), not **`UserServiceImpl`** (concrete)
- Services are injected through constructors
- Easy to swap implementations (testing, different data sources)

## 🎨 UI/UX Design System

### Color Palette

- **Primary**: Deep Indigo/Blue (`#3F51B5`) - Main brand color
- **Secondary**: Teal/Cyan (`#009688`) - Accent elements
- **Accent**: Soft Orange (`#FF9800`) - Highlights
- **Background**: Light neutral gray (`#F5F5F5`) - App background
- **Surface**: White (`#FFFFFF`) - Card backgrounds

### Typography

Consistent text styles using Material 3 typography:
- **Display**: Large headings (bold)
- **Headline**: Section titles (semi-bold)
- **Title**: Card titles (medium weight)
- **Body**: Content text (regular)
- **Label**: Small labels (small, muted)

### Spacing System

- **XS**: 4px
- **S**: 8px
- **M**: 16px
- **L**: 24px
- **XL**: 32px
- **XXL**: 48px

### Design Elements

- **Gradients**: Subtle gradients in app bars and avatar borders
- **Shadows**: Soft shadows for depth (elevation system)
- **Border Radius**: Consistent rounded corners (8px, 12px, 16px, 24px)
- **Animations**: Fade-in, hero animations, skeleton loaders

## 🔌 API Used

This application uses the **JSONPlaceholder** API:

- **Base URL**: `https://jsonplaceholder.typicode.com`
- **Users Endpoint**: `https://jsonplaceholder.typicode.com/users`
- **Avatar Images**: `https://i.pravatar.cc/150?img={id}` (generated dynamically)

### API Response Example

```json
{
  "id": 1,
  "name": "Leanne Graham",
  "username": "Bret",
  "email": "Sincere@april.biz"
}
```

### User Model

The `User` model includes:
- `id`: User identifier
- `name`: Full name
- `username`: Username
- `email`: Email address
- `image`: Profile image URL (generated dynamically from id)

## 📦 Dependencies

- `flutter`: SDK
- `http: ^1.2.0`: HTTP client for API calls
- `provider: ^6.1.1`: State management using ChangeNotifier

## 🚀 How to Run the Project

### Prerequisites

- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- An emulator or physical device

### Steps

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd week4_api_integration
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the application**:
   ```bash
   flutter run
   ```

4. **For specific platforms**:
   ```bash
   # Android
   flutter run -d android

   # iOS
   flutter run -d ios

   # Web
   flutter run -d chrome
   ```

## 🎨 UI/UX Features

### Material 3 Design
- Modern Material Design 3 components
- Custom color scheme with gradients
- Consistent typography system
- Unified spacing and elevation

### Animations
- **Fade-in animations**: List items appear smoothly
- **Hero animations**: Profile image transitions
- **Skeleton loaders**: Animated loading placeholders
- **Smooth transitions**: State changes are animated

### User Experience
- **Pull-to-refresh**: Refresh user list by pulling down
- **Error recovery**: Retry button for failed requests
- **Empty states**: Meaningful messages when no data
- **Loading states**: Skeleton loaders instead of blank screens
- **Accessibility**: Proper contrast ratios and readable fonts

## 🔒 Error Handling

The application handles various error scenarios with specific exception types:

1. **Network Errors** (`NetworkException`): Connection issues
2. **Server Errors** (`ServerException`): HTTP status codes (non-200)
3. **Parse Errors** (`ParseException`): JSON parsing failures
4. **Unknown Errors** (`UnknownException`): Unexpected errors

All errors are displayed with appropriate icons and user-friendly messages.

## 🛡️ Layout Safety

The application implements comprehensive layout safety measures to prevent hit test errors:

- **Explicit Constraints**: All widgets have explicit size constraints
- **Layout Completion Tracking**: Animations only start after layout is complete
- **Material Wrappers**: InkWell widgets are wrapped in Material for proper hit testing
- **Hero Widget Safety**: Hero widgets have stable source and destination sizes
- **Safe Navigation**: Navigation only occurs after layout completion

## 📝 Code Quality

- ✅ **SOLID Principles**: Fully compliant
- ✅ **MVVM Architecture**: Strictly applied
- ✅ **Dependency Injection**: Constructor-based
- ✅ **Clean Code**: Well-commented and organized
- ✅ **Design System**: Centralized colors, typography, spacing
- ✅ **Animations**: Smooth and meaningful
- ✅ **Error Handling**: Comprehensive exception handling
- ✅ **Accessibility**: Proper contrast and font sizes
- ✅ **Layout Safety**: Zero hit test exceptions

## 🧪 Testing

The architecture supports easy testing through dependency injection:

```dart
// Example test setup
final mockService = MockUserService();
final viewModel = UserViewModel(mockService);
// Test viewModel behavior
```

## 📸 Screenshots

_Add screenshots here:_
- User List Screen with skeleton loading
- User List Screen with data
- User Profile Screen
- Error state with retry
- Empty state

## 📄 License

This project is created for educational purposes as part of Week 4: API Integration and Networking.

## 👨‍💻 Development

### Key Architectural Decisions

1. **SOLID Principles**: Applied throughout for maintainability
2. **Dependency Injection**: Services injected via constructors
3. **Abstraction**: ViewModels depend on service interfaces
4. **Design System**: Centralized theme, colors, and typography
5. **Layout Safety**: Comprehensive measures to prevent hit test errors
6. **Animations**: Smooth, meaningful transitions

### Best Practices Followed

- ✅ Single Responsibility Principle
- ✅ Open/Closed Principle
- ✅ Liskov Substitution Principle
- ✅ Interface Segregation Principle
- ✅ Dependency Inversion Principle
- ✅ MVVM architecture separation
- ✅ No business logic in UI
- ✅ Comprehensive error handling
- ✅ Beautiful, consistent UI
- ✅ Smooth animations
- ✅ Reusable widgets
- ✅ Design system implementation
- ✅ Layout safety measures

---

**Production-ready Flutter app with SOLID principles, beautiful UI, and zero layout exceptions!** 🚀
