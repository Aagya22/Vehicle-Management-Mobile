// import 'auth_repository.dart';
// import 'entities.dart';
//
// class Login {
//   const Login(this._repo);
//   final AuthRepository _repo;
//   Future<AuthSession> call(String email, String password) =>
//       _repo.login(email: email.trim().toLowerCase(), password: password);
// }
//
// class Register {
//   const Register(this._repo);
//   final AuthRepository _repo;
//   Future<AuthSession> call(String fullName, String email, String password, UserRole role) =>
//       _repo.register(
//         fullName: fullName.trim(),
//         email: email.trim().toLowerCase(),
//         password: password,
//         role: role,
//       );
// }
//
// class HasSession {
//   const HasSession(this._repo);
//   final AuthRepository _repo;
//   Future<bool> call() => _repo.hasSession();
// }
//
// abstract final class AuthRules {
//   static bool name(String v) => v.trim().length >= 2;
//   static bool email(String v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
//   static bool password(String v) => v.length >= 8;
// }
