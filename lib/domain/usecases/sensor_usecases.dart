import '../entities/sensor.dart';
import '../repositories/sensor_repository.dart';

class GetSensorsUseCase {
  final SensorRepository repository;

  GetSensorsUseCase(this.repository);

  Future<List<Sensor>> call() => repository.getSensors();
}

class WatchSensorsUseCase {
  final SensorRepository repository;

  WatchSensorsUseCase(this.repository);

  Stream<List<Sensor>> call() => repository.watchSensors();
}
