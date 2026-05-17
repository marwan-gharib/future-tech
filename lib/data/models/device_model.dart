import '../../domain/entities/device.dart';

class DeviceModel extends Device {
  const DeviceModel({
    required super.id,
    required super.name,
    required super.path,
    required super.status,
    required super.icon,
  });

  factory DeviceModel.fromEntity(Device device) {
    return DeviceModel(
      id: device.id,
      name: device.name,
      path: device.path,
      status: device.status,
      icon: device.icon,
    );
  }

  Device toEntity() => Device(
        id: id,
        name: name,
        path: path,
        status: status,
        icon: icon,
      );
}
