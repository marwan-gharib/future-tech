import '../../domain/entities/sensor.dart';
import '../../domain/repositories/sensor_repository.dart';
import '../datasources/sensor_remote_datasource.dart';

class SensorRepositoryImpl implements SensorRepository {
  final SensorRemoteDataSource remoteDataSource;

  SensorRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<Sensor>> watchSensors() {
    return remoteDataSource.watchSensors().map((models) {
      return models.map((m) => m.toEntity()).toList();
    });
  }
}
