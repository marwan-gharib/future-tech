import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/device.dart';
import '../../domain/usecases/device_usecases.dart';

part 'device_state.dart';

/// Cubit for device state management - replaces setState in dashboard/commands
class DeviceCubit extends Cubit<DeviceState> {
  final GetDevicesUseCase getDevices;
  final WatchDevicesUseCase watchDevices;
  final ToggleDeviceUseCase toggleDevice;

  // Local state tracking - preserves original statuses list behavior
  final List<bool> _localStatuses = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];

  DeviceCubit({
    required this.getDevices,
    required this.watchDevices,
    required this.toggleDevice,
  }) : super(const DeviceInitial());

  /// Get current local statuses - used for quick access
  List<bool> get statuses => _localStatuses;

  /// Initialize device listener - same logic as original initState
  void initialize() async {
    emit(const DeviceLoading());
    try {
      final devices = await getDevices();
      _syncStatusesFromDevices(devices);
      emit(DeviceLoaded(devices));

      // Start listening to changes - same as original Firebase listener
      watchDevices().listen((devices) {
        _syncStatusesFromDevices(devices);
        if (state is DeviceLoaded) {
          emit(DeviceLoaded(devices));
        }
      });
    } catch (e) {
      emit(DeviceError(e.toString()));
    }
  }

  /// Toggle device - preserves exact logic from original commands.dart/dashBoard.dart
  Future<void> toggleDeviceStatus(int deviceId, bool status) async {
    try {
      _localStatuses[deviceId] = status;
      await toggleDevice(deviceId, status);
      // Re-fetch to ensure sync
      final devices = await getDevices();
      emit(DeviceLoaded(devices));
    } catch (e) {
      emit(DeviceError(e.toString()));
    }
  }

  /// Sync local statuses from device list
  void _syncStatusesFromDevices(List<Device> devices) {
    for (int i = 0; i < devices.length && i < _localStatuses.length; i++) {
      _localStatuses[i] = devices[i].status;
    }
  }

  /// Turn on device - mimics turnOn() from commands.dart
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

  /// Turn off device - mimics turnOff() from commands.dart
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
