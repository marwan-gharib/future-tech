import '../../domain/entities/sensor.dart';

class SensorModel extends Sensor {
  const SensorModel({
    required super.id,
    required super.name,
    required super.path,
    required super.value,
    required super.unit,
  });

  factory SensorModel.fromEntity(Sensor sensor) {
    return SensorModel(
      id: sensor.id,
      name: sensor.name,
      path: sensor.path,
      value: sensor.value,
      unit: sensor.unit,
    );
  }

  Sensor toEntity() => Sensor(
        id: id,
        name: name,
        path: path,
        value: value,
        unit: unit,
      );
}
