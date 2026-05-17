import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/sensor_remote_datasource.dart';
import '../../domain/entities/sensor.dart';
import '../../domain/usecases/sensor_usecases.dart';

part 'sensor_state.dart';

/// Cubit for sensor state management - replaces setState in monitor.dart
class SensorCubit extends Cubit<SensorState> {
  final GetSensorsUseCase getSensors;
  final WatchSensorsUseCase watchSensors;
  final SensorRemoteDataSource remoteDataSource;

  // Local state tracking - preserves original analogValues list behavior
  final List<String> _analogValues = ["0", "0", "0"];

  SensorCubit({
    required this.getSensors,
    required this.watchSensors,
    required this.remoteDataSource,
  }) : super(const SensorInitial());

  /// Get current analog values - used for UI calculations
  List<String> get analogValues => _analogValues;

  /// Initialize sensor listener - same logic as original monitor.dart initState
  void initialize() async {
    emit(const SensorLoading());
    try {
      final sensors = await getSensors();
      _updateAnalogValues(sensors);
      emit(SensorLoaded(sensors, _analogValues));

      // Start listening to changes - exact same as original Firebase listener
      watchSensors().listen((sensors) {
        _updateAnalogValues(sensors);
        emit(SensorLoaded(sensors, _analogValues));
      });
    } catch (e) {
      emit(SensorError(e.toString()));
    }
  }

  /// Update analog values from sensor readings
  void _updateAnalogValues(List<Sensor> sensors) {
    for (int i = 0; i < sensors.length && i < _analogValues.length; i++) {
      _analogValues[i] = sensors[i].value;
    }
  }
}
