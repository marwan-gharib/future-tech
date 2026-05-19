import 'package:firebase_database/firebase_database.dart';
import 'package:get_it/get_it.dart';

import '../../data/datasources/device_remote_datasource.dart';
import '../../data/datasources/sensor_remote_datasource.dart';
import '../../data/repositories/device_repository_impl.dart';
import '../../data/repositories/sensor_repository_impl.dart';
import '../../domain/repositories/device_repository.dart';
import '../../domain/repositories/sensor_repository.dart';
import '../../domain/usecases/device_usecases.dart';
import '../../domain/usecases/sensor_usecases.dart';
import '../../presentation/cubits/command_cubit.dart';
import '../../presentation/cubits/device_cubit.dart';
import '../../presentation/cubits/sensor_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<FirebaseDatabase>(FirebaseDatabase.instance);

  getIt.registerLazySingleton<DeviceRemoteDataSource>(
    () => DeviceRemoteDataSource(getIt<FirebaseDatabase>()),
  );

  getIt.registerLazySingleton<SensorRemoteDataSource>(
    () => SensorRemoteDataSource(getIt<FirebaseDatabase>()),
  );

  getIt.registerLazySingleton<DeviceRepository>(
    () => DeviceRepositoryImpl(getIt<DeviceRemoteDataSource>()),
  );

  getIt.registerLazySingleton<SensorRepository>(
    () => SensorRepositoryImpl(getIt<SensorRemoteDataSource>()),
  );

  getIt.registerLazySingleton<WatchDevicesUseCase>(
    () => WatchDevicesUseCase(getIt<DeviceRepository>()),
  );

  getIt.registerLazySingleton<ToggleDeviceUseCase>(
    () => ToggleDeviceUseCase(getIt<DeviceRepository>()),
  );

  getIt.registerLazySingleton<WatchSensorsUseCase>(
    () => WatchSensorsUseCase(getIt<SensorRepository>()),
  );

  getIt.registerFactory<CommandCubit>(
    () => CommandCubit(toggleDeviceUseCase: getIt<ToggleDeviceUseCase>()),
  );

  getIt.registerFactory<DeviceCubit>(
    () => DeviceCubit(
      watchDevicesUseCase: getIt<WatchDevicesUseCase>(),
      toggleDeviceUseCase: getIt<ToggleDeviceUseCase>(),
    ),
  );

  getIt.registerFactory<SensorCubit>(
    () => SensorCubit(watchSensorsUseCase: getIt<WatchSensorsUseCase>()),
  );
}
