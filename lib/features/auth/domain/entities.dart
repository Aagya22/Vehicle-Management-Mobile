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

/// Chosen at registration only. The backend needs a `role` column for this.
enum UserRole { customer, owner }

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
