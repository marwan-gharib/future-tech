import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/device_usecases.dart';
import 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final WatchDevicesUseCase watchDevicesUseCase;
  final ToggleDeviceUseCase toggleDeviceUseCase;
  StreamSubscription? _subscription;

  DeviceCubit({
    required this.watchDevicesUseCase,
    required this.toggleDeviceUseCase,
  }) : super(const DeviceInitial()) {
    _init();
  }

  void _init() {
    emit(const DeviceLoading());
    _subscription = watchDevicesUseCase.call().listen(
      (devices) {
        emit(DeviceLoaded(devices));
      },
      onError: (error) {
        emit(DeviceError(error.toString()));
      },
    );
  }

  Future<void> toggleDevice(int deviceId, bool status) async {
    try {
      await toggleDeviceUseCase.call(deviceId, status);
    } catch (e) {
      // Stream will automatically update the UI state, but if the toggle itself fails,
      // we can handle error here if needed.
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
