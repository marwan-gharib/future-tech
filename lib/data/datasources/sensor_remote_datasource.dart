import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/sensor_model.dart';

class SensorRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;

  SensorRemoteDataSource(this.firebaseDatabase);

  static const _sensorNames = ['Gas', 'Temperature', 'Humidity'];
  static const _sensorUnits = ['%', '°C', '%'];
  static const _sensorPaths = FirebasePaths.sensorPaths;

  Stream<List<SensorModel>> watchSensors() {
    final values = List<String>.filled(_sensorPaths.length, '0');
    final subscriptions = <StreamSubscription<DatabaseEvent>>[];
    late StreamController<List<SensorModel>> controller;

    List<SensorModel> buildList() => List.generate(
          _sensorPaths.length,
          (i) => SensorModel(
            id: i,
            name: _sensorNames[i],
            path: _sensorPaths[i],
            value: values[i],
            unit: _sensorUnits[i],
          ),
        );

    controller = StreamController<List<SensorModel>>(
      onCancel: () async {
        for (final sub in subscriptions) {
          await sub.cancel();
        }
        subscriptions.clear();
      },
    );

    controller.add(buildList());

    for (int i = 0; i < _sensorPaths.length; i++) {
      final index = i;
      final sub = firebaseDatabase.ref(_sensorPaths[index]).onValue.listen(
        (DatabaseEvent event) {
          if (controller.isClosed) return;
          final data = event.snapshot.value;
          values[index] = (data ?? '0').toString();
          controller.add(buildList());
        },
        onError: (_) {},
      );
      subscriptions.add(sub);
    }

    return controller.stream;
  }
}
