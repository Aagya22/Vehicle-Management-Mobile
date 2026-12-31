import 'package:dio/dio.dart';
import 'package:sawari/features/owner/domain/owner_repository.dart';

class MockOwnerRepository implements OwnerRepository {
  final List<Map<String, dynamic>> _rows = [
    {
      'id': '1',
      'name': 'Suzuki Swift',
      'pricePerDay': 4500,
      'status': 'active',
    },
    {
      'id': '2',
      'name': 'Mahindra Scorpio',
      'pricePerDay': 9000,
      'status': 'pending',
    },
  ];

  final List<Map<String, dynamic>> _requests = [
    _request(
      '1',
      'Aarav Shrestha',
      '2027-01-02',
      '2027-01-04',
      9000,
      'pending',
    ),
    _request('2', 'Sita Gurung', '2026-12-08', '2026-12-10', 9000, 'returned'),
  ];

  static Map<String, dynamic> _request(
    String id,
    String customer,
    String from,
    String to,
    int amount,
    String status,
  ) => {
    'id': id,
    'customer': customer,
    'vehicleName': 'Suzuki Swift',
    'from': from,
    'to': to,
    'amount': amount,
    'status': status,
  };

  Map<String, dynamic> _find(String id) =>
      _requests.firstWhere((r) => r['id'] == id);

  @override
  Future<List<OwnerRequest>> requests() async =>
      _requests.map(OwnerRequest.fromJson).toList();

  /// The mock customer pays an approved booking the next time it is read.
  @override
  Future<OwnerRequest> request(String id) async {
    final row = _find(id);
    final result = OwnerRequest.fromJson(row);
    if (row['status'] == 'approved') row['status'] = 'paid';
    return result;
  }

  @override
  Future<void> decide(String id, bool accept) async =>
      _find(id)['status'] = accept ? 'approved' : 'rejected';

  @override
  Future<void> recordHandover(
    String id, {
    required bool isReturn,
    required String photo,
  }) async => _find(id)['status'] = isReturn ? 'returned' : 'active';

  @override
  Future<List<OwnerVehicle>> vehicles() async =>
      _rows.map(OwnerVehicle.fromJson).toList();

  @override
  Future<void> setAvailable(String id, bool available) async =>
      _rows.firstWhere((r) => r['id'] == id)['status'] = available
      ? 'active'
      : 'unavailable';

  @override
  Future<void> addVehicle(
    Map<String, String> fields,
    String photo,
    String document,
  ) async => _rows.add({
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
    return [
      for (final j in res.data!)
        OwnerVehicle.fromJson(j as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> setAvailable(String id, bool available) =>
      _dio.patch<void>('/owner/vehicles/$id', data: {'available': available});

  @override
  Future<void> addVehicle(
    Map<String, String> fields,
    String photo,
    String document,
  ) async {
    await _dio.post<void>(
      '/owner/vehicles',
      data: FormData.fromMap({
        ...fields,
        'photo': await MultipartFile.fromFile(photo),
        'document': await MultipartFile.fromFile(document),
      }),
    );
  }

  @override
  Future<List<OwnerRequest>> requests() async {
    final res = await _dio.get<List<dynamic>>('/owner/bookings');
    return [
      for (final j in res.data!)
        OwnerRequest.fromJson(j as Map<String, dynamic>),
    ];
  }

  @override
  Future<OwnerRequest> request(String id) async => OwnerRequest.fromJson(
    (await _dio.get<Map<String, dynamic>>('/owner/bookings/$id')).data!,
  );

  @override
  Future<void> decide(String id, bool accept) =>
      _dio.post<void>('/owner/bookings/$id/${accept ? 'accept' : 'reject'}');

  @override
  Future<void> recordHandover(
    String id, {
    required bool isReturn,
    required String photo,
  }) async {
    await _dio.post<void>(
      '/owner/bookings/$id/${isReturn ? 'return' : 'handover'}',
      data: FormData.fromMap({'photo': await MultipartFile.fromFile(photo)}),
    );
  }
}
