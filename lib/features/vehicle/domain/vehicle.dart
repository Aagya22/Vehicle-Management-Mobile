
class Vehicle {
  const Vehicle({required this.id, required this.name, required this.type, required this.city,
      required this.transmission, required this.fuel, required this.seats,
      required this.pricePerDay, required this.deposit, required this.rating,
      required this.available, required this.ownerName});

  final String id, name, type, city, transmission, fuel, ownerName;
  final int seats, pricePerDay, deposit;
  final double rating;
  final bool available;
}

class VehicleFilter {
  const VehicleFilter({this.type, this.transmission, this.maxPrice, this.cheapestFirst = false});
  final String? type, transmission;
  final int? maxPrice;
  final bool cheapestFirst;
}

String npr(int v) => 'NPR $v';
