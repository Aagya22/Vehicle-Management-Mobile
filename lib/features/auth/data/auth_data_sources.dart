// import 'package:dio/dio.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
//
// import '../domain/entities.dart';
//
// /// Assumed API contract. Adjust paths and keys to match your NestJS controller.
// class AuthRemoteDataSource {
//   const AuthRemoteDataSource(this._dio);
//   final Dio _dio;
//
//   Future<AuthSession> login(String email, String password) =>
//       _post('/auth/login', {'email': email, 'password': password});
//
//   Future<AuthSession> register(String fullName, String email, String password) =>
//       _post('/auth/register', {'fullName': fullName, 'email': email, 'password': password});
//
//   Future<AuthSession> _post(String path, Map<String, dynamic> body) async {
//     final res = await _dio.post<Map<String, dynamic>>(path, data: body);
//     final json = res.data!;
//     final u = json['user'] as Map<String, dynamic>?;
//     return AuthSession(
//       accessToken: json['accessToken'] as String,
//       refreshToken: json['refreshToken'] as String,
//       user: u == null
//           ? null
//           : User(
//               id: u['id'] as String,
//               fullName: u['fullName'] as String,
//               email: u['email'] as String,
//             ),
//     );
//   }
// }
//
// class AuthLocalDataSource {
//   const AuthLocalDataSource(this._storage);
//   final FlutterSecureStorage _storage;
//
//   Future<void> save(AuthSession s) async {
//     await _storage.write(key: 'access_token', value: s.accessToken);
//     await _storage.write(key: 'refresh_token', value: s.refreshToken);
//   }
//
//   Future<void> saveRole(UserRole role) => _storage.write(key: 'role', value: role.name);
//
//   Future<String?> refreshToken() => _storage.read(key: 'refresh_token');
// }
