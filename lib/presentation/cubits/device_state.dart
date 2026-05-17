part of 'device_cubit.dart';

/// Device state hierarchy for state management
sealed class DeviceState extends Equatable {
  const DeviceState();

  @override
  List<Object> get props => [];
}

/// Initial state
class DeviceInitial extends DeviceState {
  const DeviceInitial();
}

/// Loading state
class DeviceLoading extends DeviceState {
  const DeviceLoading();
}

/// Loaded state with devices
class DeviceLoaded extends DeviceState {
  final List<Device> devices;

  const DeviceLoaded(this.devices);

  @override
  List<Object> get props => [devices];
}

/// Error state
class DeviceError extends DeviceState {
  final String message;

  const DeviceError(this.message);

  @override
  List<Object> get props => [message];
}
