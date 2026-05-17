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
  // Firebase
  getIt.registerSingleton<FirebaseDatabase>(FirebaseDatabase.instance);

  // Data Sources
  getIt.registerSingleton<DeviceRemoteDataSource>(
    DeviceRemoteDataSource(getIt<FirebaseDatabase>()),
  );

  getIt.registerSingleton<SensorRemoteDataSource>(
    SensorRemoteDataSource(getIt<FirebaseDatabase>()),
  );

  // Repositories
  getIt.registerSingleton<DeviceRepository>(
    DeviceRepositoryImpl(getIt<DeviceRemoteDataSource>()),
  );

  getIt.registerSingleton<SensorRepository>(
    SensorRepositoryImpl(getIt<SensorRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerSingleton<GetDevicesUseCase>(
    GetDevicesUseCase(getIt<DeviceRepository>()),
  );

  getIt.registerSingleton<WatchDevicesUseCase>(
    WatchDevicesUseCase(getIt<DeviceRepository>()),
  );

  getIt.registerSingleton<ToggleDeviceUseCase>(
    ToggleDeviceUseCase(getIt<DeviceRepository>()),
  );

  getIt.registerSingleton<GetSensorsUseCase>(
    GetSensorsUseCase(getIt<SensorRepository>()),
  );

  getIt.registerSingleton<WatchSensorsUseCase>(
    WatchSensorsUseCase(getIt<SensorRepository>()),
  );

  // Cubits
  getIt.registerSingleton<DeviceCubit>(
    DeviceCubit(
      getDevices: getIt<GetDevicesUseCase>(),
      watchDevices: getIt<WatchDevicesUseCase>(),
      toggleDevice: getIt<ToggleDeviceUseCase>(),
    ),
  );

  getIt.registerSingleton<SensorCubit>(
    SensorCubit(
      getSensors: getIt<GetSensorsUseCase>(),
      watchSensors: getIt<WatchSensorsUseCase>(),
      remoteDataSource: getIt<SensorRemoteDataSource>(),
    ),
  );

  getIt.registerSingleton<CommandCubit>(
    CommandCubit(deviceCubit: getIt<DeviceCubit>()),
  );
}
