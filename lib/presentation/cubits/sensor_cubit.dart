import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/sensor_usecases.dart';
import 'sensor_state.dart';

class SensorCubit extends Cubit<SensorState> {
  final WatchSensorsUseCase watchSensorsUseCase;
  StreamSubscription? _subscription;

  SensorCubit({required this.watchSensorsUseCase}) : super(const SensorInitial()) {
    _init();
  }

  void _init() {
    emit(const SensorLoading());
    _subscription = watchSensorsUseCase.call().listen(
      (sensors) {
        emit(SensorLoaded(sensors));
      },
      onError: (error) {
        emit(SensorError(error.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
