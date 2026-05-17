import '../entities/device.dart';
import '../repositories/device_repository.dart';

class GetDevicesUseCase {
  final DeviceRepository repository;

  GetDevicesUseCase(this.repository);

  Future<List<Device>> call() => repository.getDevices();
}

class WatchDevicesUseCase {
  final DeviceRepository repository;

  WatchDevicesUseCase(this.repository);

  Stream<List<Device>> call() => repository.watchDevices();
}

class ToggleDeviceUseCase {
  final DeviceRepository repository;

  ToggleDeviceUseCase(this.repository);

  Future<void> call(int deviceId, bool status) =>
      repository.setDeviceStatus(deviceId, status);
}
