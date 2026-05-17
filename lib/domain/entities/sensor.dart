class Sensor {
  final int id;
  final String name;
  final String path;
  final String value;
  final String unit;

  const Sensor({
    required this.id,
    required this.name,
    required this.path,
    required this.value,
    required this.unit,
  });

  Sensor copyWith({
    int? id,
    String? name,
    String? path,
    String? value,
    String? unit,
  }) {
    return Sensor(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      value: value ?? this.value,
      unit: unit ?? this.unit,
    );
  }
}
