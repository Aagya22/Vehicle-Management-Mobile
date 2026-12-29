import 'package:sawari/features/vehicle/domain/vehicle.dart';

abstract interface class VehicleRepository {
  Future<List<Vehicle>> search(VehicleFilter filter);
  Future<Vehicle> byId(String id);
}
