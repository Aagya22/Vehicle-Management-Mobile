
class AppNotification {
  const AppNotification({required this.type, required this.bookingId});

  factory AppNotification.fromJson(Map<String, dynamic> j) =>
      AppNotification(type: j['type'] as String, bookingId: j['bookingId'] as String?);

  /// approved, payment or returnDue
  final String type;
  final String? bookingId;
}

abstract interface class NotificationRepository {
  Future<List<AppNotification>> all();
}
