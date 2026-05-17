import '../../domain/entities/sensor.dart';
import '../../domain/repositories/sensor_repository.dart';
import '../datasources/sensor_remote_datasource.dart';

class SensorRepositoryImpl implements SensorRepository {
  final SensorRemoteDataSource remoteDataSource;

  SensorRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Sensor>> getSensors() async {
    final models = await remoteDataSource.getSensors();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Stream<List<Sensor>> watchSensors() {
    return remoteDataSource.watchSensors().map((models) {
      return models.map((m) => m.toEntity()).toList();
    });
  }
}
