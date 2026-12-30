import 'package:dio/dio.dart';
import 'package:sawari/features/booking/domain/booking_repository.dart';

class MockBookingRepository implements BookingRepository {
  final List<Map<String, dynamic>> _rows = [
    _row('1', 'Hyundai Creta', '2027-01-05', '2027-01-08', 'upcoming', 32500),
    _row('2', 'Suzuki Swift', '2026-12-28', '2026-12-31', 'active', 21500),
    _row(
      '3',
      'Mahindra Scorpio',
      '2026-11-02',
      '2026-11-04',
      'completed',
      30000,
    ),
  ];

  static Map<String, dynamic> _row(
    String id,
    String name,
    String from,
    String to,
    String status,
    int total,
  ) => {
    'id': id,
    'vehicleName': name,
    'from': from,
    'to': to,
    'status': status,
    'total': total,
  };

  Map<String, dynamic> _find(String id) =>
      _rows.firstWhere((r) => r['id'] == id);

  @override
  Future<List<Booking>> mine() async => _rows.map(Booking.fromJson).toList();

  /// The mock owner approves a pending request the next time it is read.
  @override
  Future<Booking> byId(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final row = _find(id);
    final booking = Booking.fromJson(row);
    if (row['status'] == 'pending') row['status'] = 'approved';
    return booking;
  }

  @override
  Future<Booking> create(
    String vehicleId,
    String vehicleName,
    DateTime from,
    DateTime to,
    int total,
  ) async {
    final row = _row(
      '${_rows.length + 1}',
      vehicleName,
      from.toIso8601String(),
      to.toIso8601String(),
      'pending',
      total,
    );
    _rows.add(row);
    return Booking.fromJson(row);
  }

  @override
  Future<void> pay(String id, String method) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _find(id)['status'] = 'upcoming';
  }

  @override
  Future<void> cancel(String id) async => _find(id)['status'] = 'cancelled';

  @override
  Future<void> handover(
    String id, {
    required bool isReturn,
    required int odometer,
    required String fuel,
    required String photo,
  }) async => _find(id)['status'] = isReturn ? 'completed' : 'active';

  @override
  Future<void> review(
    String id,
    int vehicle,
    int owner,
    String comment,
  ) async {}

  @override
  Future<void> requestExtension(String id, DateTime until) async {}
}

/// Assumed endpoints. The server should calculate the real total.
class ApiBookingRepository implements BookingRepository {
  const ApiBookingRepository(this._dio);
  final Dio _dio;

  @override
  Future<List<Booking>> mine() async {
    final res = await _dio.get<List<dynamic>>('/bookings/me');
    return [
      for (final j in res.data!) Booking.fromJson(j as Map<String, dynamic>),
    ];
  }

  @override
  Future<Booking> byId(String id) async => Booking.fromJson(
    (await _dio.get<Map<String, dynamic>>('/bookings/$id')).data!,
  );

  @override
  Future<Booking> create(
    String vehicleId,
    String vehicleName,
    DateTime from,
    DateTime to,
    int total,
  ) async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/bookings',
      data: {
        'vehicleId': vehicleId,
        'from': from.toIso8601String(),
        'to': to.toIso8601String(),
      },
    );
    return Booking.fromJson(res.data!);
  }

  @override
  Future<void> pay(String id, String method) =>
      _dio.post<void>('/bookings/$id/pay', data: {'method': method});

  @override
  Future<void> cancel(String id) => _dio.post<void>('/bookings/$id/cancel');

  @override
  Future<void> requestExtension(String id, DateTime until) => _dio.post<void>(
    '/bookings/$id/extensions',
    data: {'until': until.toIso8601String()},
  );

  @override
  Future<void> handover(
    String id, {
    required bool isReturn,
    required int odometer,
    required String fuel,
    required String photo,
  }) async {
    await _dio.post<void>(
      '/bookings/$id/${isReturn ? 'return' : 'pickup'}',
      data: FormData.fromMap({
        'odometer': odometer,
        'fuel': fuel,
        'photo': await MultipartFile.fromFile(photo),
      }),
    );
  }

  @override
  Future<void> review(String id, int vehicle, int owner, String comment) =>
      _dio.post<void>(
        '/bookings/$id/review',
        data: {'vehicle': vehicle, 'owner': owner, 'comment': comment},
      );
}
