import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/device_model.dart';

class DeviceRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;

  DeviceRemoteDataSource(this.firebaseDatabase);

  Future<List<DeviceModel>> getDevices() async {
    final devices = <DeviceModel>[];
    final deviceNames = [
      'Home Light',
      'Garage Light',
      'Home Door',
      'Garage Door',
      'Fan',
      'Hood',
      'Window 1',
      'Window 2',
      'Plugin 1',
      'Plugin 2',
    ];

    for (int i = 0; i < FirebasePaths.devicePaths.length; i++) {
      final snapshot =
          await firebaseDatabase.ref(FirebasePaths.devicePaths[i]).get();
      final status = (snapshot.value as bool?) ?? false;

      devices.add(DeviceModel(
        id: i,
        name: deviceNames[i],
        path: FirebasePaths.devicePaths[i],
        status: status,
        icon: 'device_$i',
      ));
    }

    return devices;
  }

  Stream<List<DeviceModel>> watchDevices() async* {
    final devices = <DeviceModel>[];
    final deviceNames = [
      'Home Light',
      'Garage Light',
      'Home Door',
      'Garage Door',
      'Fan',
      'Hood',
      'Window 1',
      'Window 2',
      'Plugin 1',
      'Plugin 2',
    ];

    for (int i = 0; i < FirebasePaths.devicePaths.length; i++) {
      final snapshot =
          await firebaseDatabase.ref(FirebasePaths.devicePaths[i]).get();
      final status = (snapshot.value as bool?) ?? false;

      devices.add(DeviceModel(
        id: i,
        name: deviceNames[i],
        path: FirebasePaths.devicePaths[i],
        status: status,
        icon: 'device_$i',
      ));
    }

    yield devices;

    for (int i = 0; i < FirebasePaths.devicePaths.length; i++) {
      firebaseDatabase
          .ref(FirebasePaths.devicePaths[i])
          .onValue
          .listen((event) {
        final data = event.snapshot.value;
        if (data is bool) {
          devices[i] = devices[i].copyWith(status: data) as DeviceModel;
        }
      });
    }
  }

  Future<void> setDeviceStatus(int deviceId, bool status) async {
    try {
      await firebaseDatabase
          .ref(FirebasePaths.devicePaths[deviceId])
          .set(status);
    } catch (e) {
      rethrow;
    }
  }
}
