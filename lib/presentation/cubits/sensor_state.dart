part of 'sensor_cubit.dart';

sealed class SensorState extends Equatable {
  const SensorState();

  @override
  List<Object> get props => [];
}

class SensorInitial extends SensorState {
  const SensorInitial();
}

class SensorLoading extends SensorState {
  const SensorLoading();
}

class SensorLoaded extends SensorState {
  final List<Sensor> sensors;
  final List<String> analogValues;

  const SensorLoaded(this.sensors, this.analogValues);

  @override
  List<Object> get props => [sensors, analogValues];
}

class SensorError extends SensorState {
  final String message;

  const SensorError(this.message);

  @override
  List<Object> get props => [message];
}
