import '../entities/sensor.dart';

abstract class SensorRepository {
  Stream<List<Sensor>> watchSensors();
}
