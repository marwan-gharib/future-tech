import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';
import 'features/home/presentation/pages/commands_page.dart';
import 'features/home/presentation/pages/dashboard_page.dart';
import 'features/home/presentation/pages/monitor_page.dart';
import 'presentation/cubits/command_cubit.dart';
import 'presentation/cubits/device_cubit.dart';
import 'presentation/cubits/sensor_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  setupServiceLocator();
  runApp(MultiBlocProvider(providers: [
    BlocProvider(
        create: (context) => getIt<DeviceCubit>()..initialize(), lazy: false),
    BlocProvider(
        create: (context) => getIt<SensorCubit>()..initialize(), lazy: false),
    BlocProvider(create: (context) => getIt<CommandCubit>()),
  ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApplication();
}

class _MyApplication extends State<MyApp> {
  int _indexBar = 0;
  final List<Widget> _screens = const [Commands(), Dashboard(), Monitor()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _indexBar,
          onTap: (value) {
            setState(() {
              _indexBar = value;
            });
          },
          fixedColor: const Color.fromARGB(221, 106, 139, 53),
          backgroundColor: const Color.fromARGB(207, 0, 0, 0),
          unselectedItemColor: Colors.white,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 40),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard, size: 40),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.monitor_heart_outlined, size: 40),
              label: '',
            )
          ],
        ),
        body: Container(
          color: const Color.fromARGB(225, 0, 0, 0),
          child: _screens.elementAt(_indexBar),
        ),
      ),
    );
  }
}
