import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/device.dart';
import '../../domain/usecases/device_usecases.dart';

part 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  final GetDevicesUseCase getDevices;
  final WatchDevicesUseCase watchDevices;
  final ToggleDeviceUseCase toggleDevice;

  final List<bool> _localStatuses = List<bool>.filled(10, false);

  DeviceCubit({
    required this.getDevices,
    required this.watchDevices,
    required this.toggleDevice,
  }) : super(const DeviceInitial());

  List<bool> get statuses => _localStatuses;

  void initialize() {
    emit(const DeviceLoading());
    watchDevices().listen(
      (devices) {
        _syncStatusesFromDevices(devices);
        emit(DeviceLoaded(devices));
      },
      onError: (e) {
        emit(DeviceError(e.toString()));
      },
    );
  }

  Future<void> toggleDeviceStatus(int deviceId, bool status) async {
    try {
      _localStatuses[deviceId] = status;
      await toggleDevice(deviceId, status);
      final devices = await getDevices();
      emit(DeviceLoaded(devices));
    } catch (e) {
      emit(DeviceError(e.toString()));
    }
  }

  void _syncStatusesFromDevices(List<Device> devices) {
    for (int i = 0; i < devices.length && i < _localStatuses.length; i++) {
      _localStatuses[i] = devices[i].status;
    }
  }

  Future<void> turnOnDevice(int deviceId) async {
    try {
      _localStatuses[deviceId] = true;
      await toggleDevice(deviceId, true);
      final devices = await getDevices();
      emit(DeviceLoaded(devices));
    } catch (e) {
      emit(DeviceError(e.toString()));
    }
  }

  Future<void> turnOffDevice(int deviceId) async {
    try {
      _localStatuses[deviceId] = false;
      await toggleDevice(deviceId, false);
      final devices = await getDevices();
      emit(DeviceLoaded(devices));
    } catch (e) {
      emit(DeviceError(e.toString()));
    }
  }
}
