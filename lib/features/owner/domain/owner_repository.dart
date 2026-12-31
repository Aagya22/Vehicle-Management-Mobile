class OwnerVehicle {
  const OwnerVehicle({
    required this.id,
    required this.name,
    required this.price,
    required this.status,
  });

  factory OwnerVehicle.fromJson(Map<String, dynamic> j) => OwnerVehicle(
    id: j['id'] as String,
    name: j['name'] as String,
    price: j['pricePerDay'] as int,
    status: j['status'] as String,
  );

  final String id, name;
  final int price;

  /// active, pending, rejected or unavailable
  final String status;
}

class OwnerRequest {
  const OwnerRequest({
    required this.id,
    required this.customer,
    required this.vehicleName,
    required this.from,
    required this.to,
    required this.amount,
    required this.status,
  });

  factory OwnerRequest.fromJson(Map<String, dynamic> j) => OwnerRequest(
    id: j['id'] as String,
    customer: j['customer'] as String,
    vehicleName: j['vehicleName'] as String,
    from: DateTime.parse(j['from'] as String),
    to: DateTime.parse(j['to'] as String),
    amount: j['amount'] as int,
    status: j['status'] as String,
  );

  final String id, customer, vehicleName;
  final DateTime from, to;
  final int amount;

  /// pending, approved, paid, active, returned or rejected
  final String status;
}

abstract interface class OwnerRepository {
  Future<List<OwnerRequest>> requests();
  Future<OwnerRequest> request(String id);
  Future<void> decide(String id, bool accept);
  Future<void> recordHandover(
    String id, {
    required bool isReturn,
    required String photo,
  });
  Future<List<OwnerVehicle>> vehicles();
  Future<void> setAvailable(String id, bool available);
  Future<void> addVehicle(
    Map<String, String> fields,
    String photo,
    String document,
  );
}
