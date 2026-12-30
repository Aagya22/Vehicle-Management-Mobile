import 'package:dio/dio.dart';
import 'package:sawari/features/auth/domain/entities.dart';

/// Swap the mock for the API version in MultiRepositoryWrapper.
abstract interface class ProfileRepository {
  Future<User> me();
  Future<void> deleteAccount();
  Future<void> updateName(String name);
  Future<void> uploadDocument(String type, String path);
}

class MockProfileRepository implements ProfileRepository {
  @override
  Future<User> me() async =>
      User(id: '1', fullName: _name, email: 'aarav@example.com');

  String _name = 'Aarav Shrestha';

  @override
  Future<void> updateName(String name) async => _name = name;

  @override
  Future<void> uploadDocument(String type, String path) async {}

  @override
  Future<void> deleteAccount() async {}
}

/// Assumed endpoint: GET /users/me
class ApiProfileRepository implements ProfileRepository {
  const ApiProfileRepository(this._dio);
  final Dio _dio;

  @override
  Future<User> me() async =>
      User.fromJson((await _dio.get<Map<String, dynamic>>('/users/me')).data!);

  @override
  Future<void> deleteAccount() => _dio.delete<void>('/users/me');

  @override
  Future<void> updateName(String name) =>
      _dio.patch<void>('/users/me', data: {'fullName': name});

  @override
  Future<void> uploadDocument(String type, String path) async {
    await _dio.post<void>(
      '/users/me/documents',
      data: FormData.fromMap({
        'type': type,
        'file': await MultipartFile.fromFile(path),
      }),
    );
  }
}
