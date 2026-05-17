import '../entities/device.dart';

abstract class DeviceRepository {
  Future<List<Device>> getDevices();

  Stream<List<Device>> watchDevices();

  Future<void> toggleDevice(int deviceId, bool status);

  Future<void> setDeviceStatus(int deviceId, bool status);
}
