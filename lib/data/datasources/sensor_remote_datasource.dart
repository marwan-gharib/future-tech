import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/sensor_model.dart';

class SensorRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;
  final List<String> _currentValues = ["0", "0", "0"];

  SensorRemoteDataSource(this.firebaseDatabase);

  Future<List<SensorModel>> getSensors() async {
    final sensors = <SensorModel>[];

    final futures = [
      firebaseDatabase
          .ref(FirebasePaths.gasValue)
          .get()
          .timeout(const Duration(seconds: 5)),
      firebaseDatabase
          .ref(FirebasePaths.tempValue)
          .get()
          .timeout(const Duration(seconds: 5)),
      firebaseDatabase
          .ref(FirebasePaths.humidityValue)
          .get()
          .timeout(const Duration(seconds: 5)),
    ];

    final snapshots = await Future.wait(futures);

    _currentValues[0] = (snapshots[0].value ?? "0").toString();
    _currentValues[1] = (snapshots[1].value ?? "0").toString();
    _currentValues[2] = (snapshots[2].value ?? "0").toString();

    sensors.add(SensorModel(
      id: 0,
      name: 'Gas',
      path: FirebasePaths.gasValue,
      value: _currentValues[0],
      unit: '%',
    ));

    sensors.add(SensorModel(
      id: 1,
      name: 'Temperature',
      path: FirebasePaths.tempValue,
      value: _currentValues[1],
      unit: '°C',
    ));

    sensors.add(SensorModel(
      id: 2,
      name: 'Humidity',
      path: FirebasePaths.humidityValue,
      value: _currentValues[2],
      unit: '%',
    ));

    return sensors;
  }

  Stream<List<SensorModel>> watchSensors() {
    final controller = StreamController<List<SensorModel>>();

    final sensors = [
      const SensorModel(
          id: 0,
          name: 'Gas',
          path: FirebasePaths.gasValue,
          value: '0',
          unit: '%'),
      const SensorModel(
          id: 1,
          name: 'Temperature',
          path: FirebasePaths.tempValue,
          value: '0',
          unit: '°C'),
      const SensorModel(
          id: 2,
          name: 'Humidity',
          path: FirebasePaths.humidityValue,
          value: '0',
          unit: '%'),
    ];

    controller.add(List.from(sensors));

    final refs = [
      firebaseDatabase.ref(FirebasePaths.gasValue),
      firebaseDatabase.ref(FirebasePaths.tempValue),
      firebaseDatabase.ref(FirebasePaths.humidityValue),
    ];

    for (int i = 0; i < refs.length; i++) {
      refs[i].onValue.listen((DatabaseEvent event) {
        final data = event.snapshot.value;
        final valueStr = (data ?? "0").toString();
        _currentValues[i] = valueStr;
        sensors[i] = SensorModel(
          id: sensors[i].id,
          name: sensors[i].name,
          path: sensors[i].path,
          value: valueStr,
          unit: sensors[i].unit,
        );
        controller.add(List.from(sensors));
      }, onError: (e) {
        // Ignore individual listener errors
      });
    }

    return controller.stream;
  }

  List<String> getCurrentValues() => _currentValues;
}
