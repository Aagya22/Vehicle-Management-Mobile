
class OwnerVehicle {
  const OwnerVehicle({required this.id, required this.name, required this.price, required this.status});

  factory OwnerVehicle.fromJson(Map<String, dynamic> j) => OwnerVehicle(
      id: j['id'] as String, name: j['name'] as String,
      price: j['pricePerDay'] as int, status: j['status'] as String);

  final String id, name;
  final int price;

  /// active, pending, rejected or unavailable
  final String status;
}

abstract interface class OwnerRepository {
  Future<List<OwnerVehicle>> vehicles();
  Future<void> setAvailable(String id, bool available);
  Future<void> addVehicle(Map<String, String> fields, String photo, String document);
}
