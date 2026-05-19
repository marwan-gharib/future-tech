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

  /// Override [copyWith] to return [DeviceModel] instead of [Device],
  /// preventing a runtime [TypeError] when the result is used as a [DeviceModel].
  @override
  DeviceModel copyWith({
    int? id,
    String? name,
    String? path,
    bool? status,
    String? icon,
  }) {
    return DeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      status: status ?? this.status,
      icon: icon ?? this.icon,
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
