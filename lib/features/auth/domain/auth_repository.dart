// import 'entities.dart';
//
// enum AuthFailureType { invalidCredentials, emailTaken, network, unknown }
//
// class AuthFailure implements Exception {
//   const AuthFailure(this.type);
//   final AuthFailureType type;
// }
//
// /// Methods throw [AuthFailure].
// abstract interface class AuthRepository {
//   Future<AuthSession> login({required String email, required String password});
//   Future<AuthSession> register({
//     required String fullName,
//     required String email,
//     required String password,
//     required UserRole role,
//   });
//   Future<bool> hasSession();
// }
