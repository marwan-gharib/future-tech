import '../entities/sensor.dart';

abstract class SensorRepository {
  Future<List<Sensor>> getSensors();

  Stream<List<Sensor>> watchSensors();
}
