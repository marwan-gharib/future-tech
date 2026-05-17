import '../../domain/entities/device.dart';
import '../../domain/repositories/device_repository.dart';
import '../datasources/device_remote_datasource.dart';

class DeviceRepositoryImpl implements DeviceRepository {
  final DeviceRemoteDataSource remoteDataSource;

  DeviceRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Device>> getDevices() async {
    final models = await remoteDataSource.getDevices();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Stream<List<Device>> watchDevices() {
    return remoteDataSource.watchDevices().map((models) {
      return models.map((m) => m.toEntity()).toList();
    });
  }

  @override
  Future<void> toggleDevice(int deviceId, bool status) =>
      setDeviceStatus(deviceId, status);

  @override
  Future<void> setDeviceStatus(int deviceId, bool status) =>
      remoteDataSource.setDeviceStatus(deviceId, status);
}
