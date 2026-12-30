enum BookingStatus { pending, approved, upcoming, active, completed, cancelled }

class Booking {
  const Booking({
    required this.id,
    required this.vehicleName,
    required this.from,
    required this.to,
    required this.status,
    required this.total,
  });

  factory Booking.fromJson(Map<String, dynamic> j) => Booking(
    id: j['id'] as String,
    vehicleName: j['vehicleName'] as String,
    from: DateTime.parse(j['from'] as String),
    to: DateTime.parse(j['to'] as String),
    status: BookingStatus.values.byName(j['status'] as String),
    total: j['total'] as int,
  );

  final String id, vehicleName;
  final DateTime from, to;
  final BookingStatus status;
  final int total;
}

abstract interface class BookingRepository {
  Future<List<Booking>> mine();
  Future<Booking> byId(String id);
  Future<Booking> create(
    String vehicleId,
    String vehicleName,
    DateTime from,
    DateTime to,
    int total,
  );
  Future<void> pay(String id, String method);
  Future<void> cancel(String id);
  Future<void> handover(
    String id, {
    required bool isReturn,
    required int odometer,
    required String fuel,
    required String photo,
  });
  Future<void> review(String id, int vehicle, int owner, String comment);
  Future<void> requestExtension(String id, DateTime until);
}
