class Device {
  final int id;
  final String name;
  final String path;
  final bool status;
  final String icon;

  const Device({
    required this.id,
    required this.name,
    required this.path,
    required this.status,
    required this.icon,
  });

  Device copyWith({
    int? id,
    String? name,
    String? path,
    bool? status,
    String? icon,
  }) {
    return Device(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      status: status ?? this.status,
      icon: icon ?? this.icon,
    );
  }
}
