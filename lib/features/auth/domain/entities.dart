/// /// Mirrors the backend `users` table, without server-only fields.
/// class User {
///   const User({required this.id, required this.fullName, required this.email});
///   final String id;
///   final String fullName;
///   final String email;
/// }
///
/// /// The raw refresh token stays on the device; the server stores only its hash.
/// class AuthSession {
///   const AuthSession({required this.accessToken, required this.refreshToken, this.user});
///   final String accessToken;
///   final String refreshToken;
///   final User? user;
/// }
///
/// /// Not sent to the API yet: the backend User entity has no role column.
/// enum UserRole { customer, user }

/// Mirrors the backend `users` table, without server-only fields.
class User {
  const User({required this.id, required this.fullName, required this.email});

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as String,
    fullName: json['fullName'] as String,
    email: json['email'] as String,
  );

  final String id;
  final String fullName;
  final String email;
}

/// Kept on the device only: the backend User entity has no role column.
enum UserRole { customer, user }

enum AuthFailureType { invalidCredentials, emailTaken, network, unknown }

class AuthFailure implements Exception {
  const AuthFailure(this.type);
  final AuthFailureType type;
}

abstract final class AuthRules {
  static bool name(String v) => v.trim().length >= 2;
  static bool email(String v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
  static bool password(String v) => v.length >= 8;
}
