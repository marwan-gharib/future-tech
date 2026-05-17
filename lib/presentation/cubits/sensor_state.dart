part of 'sensor_cubit.dart';

/// Sensor state hierarchy for real-time monitoring
sealed class SensorState extends Equatable {
  const SensorState();

  @override
  List<Object> get props => [];
}

/// Initial state
class SensorInitial extends SensorState {
  const SensorInitial();
}

/// Loading state
class SensorLoading extends SensorState {
  const SensorLoading();
}

/// Loaded state with sensor readings
class SensorLoaded extends SensorState {
  final List<Sensor> sensors;
  final List<String> analogValues; // Raw values for calculations

  const SensorLoaded(this.sensors, this.analogValues);

  @override
  List<Object> get props => [sensors, analogValues];
}

/// Error state
class SensorError extends SensorState {
  final String message;

  const SensorError(this.message);

  @override
  List<Object> get props => [message];
}
