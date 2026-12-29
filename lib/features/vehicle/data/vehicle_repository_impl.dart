import 'package:sawari/features/vehicle/domain/vehicle.dart';
import 'package:sawari/features/vehicle/domain/vehicle_repository.dart';
import 'package:sawari/features/vehicle/data/vehicle_data_source.dart';

/// Filters on the device for now. Move to query parameters when the API has them.
class VehicleRepositoryImpl implements VehicleRepository {
  const VehicleRepositoryImpl(this._source);
  final VehicleDataSource _source;

  Future<List<Vehicle>> _all() async => [
        for (final j in await _source.fetchAll())
          Vehicle(
            id: j['id'] as String, name: j['name'] as String, type: j['type'] as String,
            city: j['city'] as String, transmission: j['transmission'] as String,
            fuel: j['fuel'] as String, seats: j['seats'] as int,
            pricePerDay: j['pricePerDay'] as int, deposit: j['deposit'] as int,
            rating: (j['rating'] as num).toDouble(), available: j['available'] as bool,
            ownerName: j['ownerName'] as String,
          ),
      ];

  @override
  Future<List<Vehicle>> search(VehicleFilter f) async {
    final list = (await _all())
        .where((v) =>
            (f.type == null || v.type == f.type) &&
            (f.transmission == null || v.transmission == f.transmission) &&
            (f.maxPrice == null || v.pricePerDay <= f.maxPrice!))
        .toList();
    if (f.cheapestFirst) list.sort((a, b) => a.pricePerDay.compareTo(b.pricePerDay));
    return list;
  }

  @override
  Future<Vehicle> byId(String id) async => (await _all()).firstWhere((v) => v.id == id);
}
