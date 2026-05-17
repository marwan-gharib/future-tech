import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/sensor_model.dart';

class SensorRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;
  final List<String> _currentValues = ["0", "0", "0"];

  SensorRemoteDataSource(this.firebaseDatabase);

  Future<List<SensorModel>> getSensors() async {
    final sensors = <SensorModel>[];

    final gasSnapshot =
        await firebaseDatabase.ref(FirebasePaths.gasValue).get();
    final tempSnapshot =
        await firebaseDatabase.ref(FirebasePaths.tempValue).get();
    final humiditySnapshot =
        await firebaseDatabase.ref(FirebasePaths.humidityValue).get();

    _currentValues[0] = (gasSnapshot.value ?? "0").toString();
    _currentValues[1] = (tempSnapshot.value ?? "0").toString();
    _currentValues[2] = (humiditySnapshot.value ?? "0").toString();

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

  Stream<List<SensorModel>> watchSensors() async* {
    final sensors = await getSensors();
    yield sensors;

    final refs = [
      firebaseDatabase.ref(FirebasePaths.gasValue),
      firebaseDatabase.ref(FirebasePaths.tempValue),
      firebaseDatabase.ref(FirebasePaths.humidityValue),
    ];

    for (int i = 0; i < refs.length; i++) {
      refs[i].onValue.listen((DatabaseEvent event) {
        final data = event.snapshot.value;
        _currentValues[i] = data.toString();
      });
    }
  }

  List<String> getCurrentValues() => _currentValues;
}
