import 'package:dio/dio.dart';
import 'package:sawari/features/notification/domain/notification_repository.dart';

class MockNotificationRepository implements NotificationRepository {
  @override
  Future<List<AppNotification>> all() async => const [
        AppNotification(type: 'returnDue', bookingId: '2'),
        AppNotification(type: 'payment', bookingId: '1'),
        AppNotification(type: 'approved', bookingId: '1'),
      ];
}

/// Assumed endpoint: GET /notifications
class ApiNotificationRepository implements NotificationRepository {
  const ApiNotificationRepository(this._dio);
  final Dio _dio;

  @override
  Future<List<AppNotification>> all() async {
    final res = await _dio.get<List<dynamic>>('/notifications');
    return [for (final j in res.data!) AppNotification.fromJson(j as Map<String, dynamic>)];
  }
}
