import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../../core/constants/firebase_paths.dart';
import '../models/device_model.dart';

class DeviceRemoteDataSource {
  final FirebaseDatabase firebaseDatabase;

  DeviceRemoteDataSource(this.firebaseDatabase);

  static const _deviceNames = [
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

  Stream<List<DeviceModel>> watchDevices() {
    final statuses = List<bool>.filled(FirebasePaths.devicePaths.length, false);
    final subscriptions = <StreamSubscription<DatabaseEvent>>[];
    late StreamController<List<DeviceModel>> controller;

    List<DeviceModel> buildList() => List.generate(
          FirebasePaths.devicePaths.length,
          (i) => DeviceModel(
            id: i,
            name: _deviceNames[i],
            path: FirebasePaths.devicePaths[i],
            status: statuses[i],
            icon: 'device_$i',
          ),
        );

    controller = StreamController<List<DeviceModel>>(
      onCancel: () async {
        for (final sub in subscriptions) {
          await sub.cancel();
        }
        subscriptions.clear();
      },
    );

    controller.add(buildList());

    for (int i = 0; i < FirebasePaths.devicePaths.length; i++) {
      final index = i;
      final sub =
          firebaseDatabase.ref(FirebasePaths.devicePaths[index]).onValue.listen(
        (DatabaseEvent event) {
          if (controller.isClosed) return;
          final data = event.snapshot.value;
          statuses[index] = data is bool ? data : false;
          controller.add(buildList());
        },
        onError: (_) {},
      );
      subscriptions.add(sub);
    }

    return controller.stream;
  }

  Future<void> setDeviceStatus(int deviceId, bool status) =>
      firebaseDatabase.ref(FirebasePaths.devicePaths[deviceId]).set(status);
}
