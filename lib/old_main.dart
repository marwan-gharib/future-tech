import "package:flutter/material.dart";
import 'package:firebase_core/firebase_core.dart';
import 'commands.dart';
import 'dashBoard.dart';
import 'monitor.dart';

ValueNotifier<bool> isListeningNotifier = ValueNotifier<bool>(false);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApplication();
}

class _MyApplication extends State<MyApp> {
  int indexBar = 0;
  List<Widget> app = const [Commands(), Dashboard(), Monitor()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          bottomNavigationBar: BottomNavigationBar(
              currentIndex: indexBar,
              onTap: (value) {
                setState(() {
                  indexBar = value;
                });
              },
              fixedColor: const Color.fromARGB(221, 106, 139, 53),
              backgroundColor: const Color.fromARGB(207, 0, 0, 0),
              unselectedItemColor: Colors.white,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.home,
                      size: 40,
                    ),
                    label: ''),
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.dashboard,
                      size: 40,
                    ),
                    label: ''),
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.monitor_heart_outlined,
                      size: 40,
                    ),
                    label: '')
              ]),
          // *********************************************
          body: Container(
              color: const Color.fromARGB(225, 0, 0, 0),
              child: app.elementAt(indexBar)),
        ));
  }
}
