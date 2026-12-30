import 'package:dio/dio.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';

class MockOwnerRepository implements OwnerRepository {
  final List<Map<String, dynamic>> _rows = [
    {'id': '1', 'name': 'Suzuki Swift', 'pricePerDay': 4500, 'status': 'active'},
    {'id': '2', 'name': 'Mahindra Scorpio', 'pricePerDay': 9000, 'status': 'pending'},
  ];

  @override
  Future<List<OwnerVehicle>> vehicles() async => _rows.map(OwnerVehicle.fromJson).toList();

  @override
  Future<void> setAvailable(String id, bool available) async =>
      _rows.firstWhere((r) => r['id'] == id)['status'] = available ? 'active' : 'unavailable';

  @override
  Future<void> addVehicle(Map<String, String> fields, String photo, String document) async =>
      _rows.add({
        'id': '${_rows.length + 1}',
        'name': fields['name'],
        'pricePerDay': int.parse(fields['pricePerDay']!),
        'status': 'pending',
      });
}

/// Assumed endpoints under /owner/vehicles.
class ApiOwnerRepository implements OwnerRepository {
  const ApiOwnerRepository(this._dio);
  final Dio _dio;

  @override
  Future<List<OwnerVehicle>> vehicles() async {
    final res = await _dio.get<List<dynamic>>('/owner/vehicles');
    return [for (final j in res.data!) OwnerVehicle.fromJson(j as Map<String, dynamic>)];
  }

  @override
  Future<void> setAvailable(String id, bool available) =>
      _dio.patch<void>('/owner/vehicles/$id', data: {'available': available});

  @override
  Future<void> addVehicle(Map<String, String> fields, String photo, String document) async {
    await _dio.post<void>('/owner/vehicles', data: FormData.fromMap({
      ...fields,
      'photo': await MultipartFile.fromFile(photo),
      'document': await MultipartFile.fromFile(document),
    }));
  }
}
