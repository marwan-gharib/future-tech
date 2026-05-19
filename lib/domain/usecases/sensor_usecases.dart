import '../entities/sensor.dart';
import '../repositories/sensor_repository.dart';

class WatchSensorsUseCase {
  final SensorRepository repository;

  WatchSensorsUseCase(this.repository);

  Stream<List<Sensor>> call() => repository.watchSensors();
}
