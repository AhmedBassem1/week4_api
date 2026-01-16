/// User model representing a user from JSONPlaceholder API
/// Single Responsibility: Only handles user data structure
class User {
  final int id;
  final String name;
  final String email;
  final String username;
  final String? image;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.username,
    this.image,
  });

  /// Create User instance from JSON
  /// Single Responsibility: Only handles JSON deserialization
  factory User.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as int;
    return User(
      id: id,
      name: json['name'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      // Generate image URL dynamically based on user id
      image: 'https://i.pravatar.cc/150?img=$id',
    );
  }

  /// Convert User instance to JSON
  /// Single Responsibility: Only handles JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'username': username,
      'image': image,
    };
  }

  /// Create a copy of User with updated fields
  User copyWith({
    int? id,
    String? name,
    String? email,
    String? username,
    String? image,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      image: image ?? this.image,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, username: $username, image: $image)';
  }
}
