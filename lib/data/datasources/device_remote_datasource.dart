import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/device_model.dart';

class DeviceRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;

  DeviceRemoteDataSource(this.firebaseDatabase);

  Future<List<DeviceModel>> getDevices() async {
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

    final futures = FirebasePaths.devicePaths
        .map((path) => firebaseDatabase.ref(path).get().timeout(const Duration(seconds: 5)));
    final snapshots = await Future.wait(futures);

    final devices = <DeviceModel>[];
    for (int i = 0; i < snapshots.length; i++) {
      final status = (snapshots[i].value as bool?) ?? false;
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

  Stream<List<DeviceModel>> watchDevices() {
    final controller = StreamController<List<DeviceModel>>();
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
      devices.add(DeviceModel(
        id: i,
        name: deviceNames[i],
        path: FirebasePaths.devicePaths[i],
        status: false,
        icon: 'device_$i',
      ));
    }

    // Yield initial default state
    controller.add(List.from(devices));

    for (int i = 0; i < FirebasePaths.devicePaths.length; i++) {
      firebaseDatabase
          .ref(FirebasePaths.devicePaths[i])
          .onValue
          .listen((event) {
        final data = event.snapshot.value;
        final bool status = data is bool ? data : false;
        devices[i] = devices[i].copyWith(status: status) as DeviceModel;
        controller.add(List.from(devices));
      }, onError: (e) {
        // Ignore individual listener errors
      });
    }

    return controller.stream;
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
