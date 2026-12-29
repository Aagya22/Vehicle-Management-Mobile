import 'package:dio/dio.dart';
import 'package:sawari/features/auth/domain/entities.dart';

/// Swap the mock for the API version in MultiRepositoryWrapper.
abstract interface class ProfileRepository {
  Future<User> me();
}

class MockProfileRepository implements ProfileRepository {
  @override
  Future<User> me() async => const User(
    id: '1',
    fullName: 'Aarav Shrestha',
    email: 'aarav@example.com',
  );
}

/// Assumed endpoint: GET /users/me
class ApiProfileRepository implements ProfileRepository {
  const ApiProfileRepository(this._dio);
  final Dio _dio;

  @override
  Future<User> me() async =>
      User.fromJson((await _dio.get<Map<String, dynamic>>('/users/me')).data!);
}
