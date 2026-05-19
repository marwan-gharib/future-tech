import '../entities/device.dart';
import '../repositories/device_repository.dart';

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
