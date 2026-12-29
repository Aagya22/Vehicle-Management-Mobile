import 'package:dio/dio.dart';

/// Both sources return the same JSON shape, so nothing above this file changes.
abstract interface class VehicleDataSource {
  Future<List<Map<String, dynamic>>> fetchAll();
}

class MockVehicleDataSource implements VehicleDataSource {
  @override
  Future<List<Map<String, dynamic>>> fetchAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return [
      _v('1', 'Hyundai Creta', 'SUV', 'Kathmandu', 'Automatic', 'Petrol', 5, 7500, 10000, 4.8),
      _v('2', 'Suzuki Swift', 'Car', 'Kathmandu', 'Manual', 'Petrol', 5, 4500, 8000, 4.6),
      _v('3', 'Mahindra Scorpio', 'Jeep', 'Pokhara', 'Manual', 'Diesel', 7, 9000, 12000, 4.5),
      _v('4', 'Royal Enfield Classic 350', 'Bike', 'Pokhara', 'Manual', 'Petrol', 2, 2200, 5000, 4.7),
    ];
  }

  Map<String, dynamic> _v(String id, String name, String type, String city, String gear,
          String fuel, int seats, int price, int deposit, double rating) =>
      {'id': id, 'name': name, 'type': type, 'city': city, 'transmission': gear, 'fuel': fuel,
       'seats': seats, 'pricePerDay': price, 'deposit': deposit, 'rating': rating,
       'available': true, 'ownerName': 'Sample Owner'};
}

/// Assumed endpoint: GET /vehicles returns a JSON array.
class ApiVehicleDataSource implements VehicleDataSource {
  const ApiVehicleDataSource(this._dio);
  final Dio _dio;

  @override
  Future<List<Map<String, dynamic>>> fetchAll() async {
    final res = await _dio.get<List<dynamic>>('/vehicles');
    return res.data!.cast<Map<String, dynamic>>();
  }
}
