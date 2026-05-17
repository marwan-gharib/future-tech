import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/sensor_remote_datasource.dart';
import '../../domain/entities/sensor.dart';
import '../../domain/usecases/sensor_usecases.dart';

part 'sensor_state.dart';

class SensorCubit extends Cubit<SensorState> {
  final GetSensorsUseCase getSensors;
  final WatchSensorsUseCase watchSensors;
  final SensorRemoteDataSource remoteDataSource;

  final List<String> _analogValues = ["0", "0", "0"];

  SensorCubit({
    required this.getSensors,
    required this.watchSensors,
    required this.remoteDataSource,
  }) : super(const SensorInitial());

  List<String> get analogValues => _analogValues;

  void initialize() {
    emit(const SensorLoading());
    watchSensors().listen(
      (sensors) {
        _updateAnalogValues(sensors);
        emit(SensorLoaded(sensors, _analogValues));
      },
      onError: (e) {
        emit(SensorError(e.toString()));
      },
    );
  }

  void _updateAnalogValues(List<Sensor> sensors) {
    for (int i = 0; i < sensors.length && i < _analogValues.length; i++) {
      _analogValues[i] = sensors[i].value;
    }
  }
}
