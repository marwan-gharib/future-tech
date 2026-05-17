import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    super.initState();
    for (int i = 0; i < refs.length; i++) {
      refs[i].onValue.listen((event) {
        final data = event.snapshot.value;
        if (data is bool) {
          setState(() {
            statuses[i] = data; // Update the switch state
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: myCards.length,
        itemBuilder: (context, index) => myCards[index]);
  }
}

// ignore: must_be_immutable
class Cards extends StatefulWidget {
  Icon? icon;
  String? title;
  int? index;

  Cards(
      {super.key,
      required this.icon,
      required this.title,
      required this.index});
  @override
  // ignore: no_logic_in_create_state
  State<Cards> createState() =>
      // ignore: no_logic_in_create_state
      _CardsState(icon: icon, title: title, index: index);
}

class _CardsState extends State<Cards> {
  Icon? icon;
  String? title;
  int? index;

  _CardsState({required this.icon, required this.title, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(3, 2, 3, 2),
      color: const Color.fromARGB(80, 0, 0, 0),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 15, 10, 15),
        child: ListTile(
            leading: icon,
            title: Text(
              title!,
              style: const TextStyle(color: Colors.white),
            ),
            trailing: Switch(
              activeTrackColor: const Color.fromARGB(221, 106, 139, 53),
              inactiveThumbColor: Colors.black,
              inactiveTrackColor: Colors.white,
              value: statuses[index!],
              onChanged: (val) {
                setState(() {
                  statuses[index!] = val;
                  _turnObject(index!, statuses[index!]);
                });
              },
            )),
      ),
    );
  }

  void _turnObject(int index, bool status) {
    try {
      refs[index].set(status).catchError((error) {});
      // ignore: empty_catches
    } catch (e) {}
  }
}

List<bool> statuses = [
  false,
  false,
  false,
  false,
  false,
  false,
  false,
  false,
  false,
  false
];

final List<DatabaseReference> refs = [
  FirebaseDatabase.instance.ref('home_led/status'),
  FirebaseDatabase.instance.ref('garage_led/status'),
  FirebaseDatabase.instance.ref('home_door/status'),
  FirebaseDatabase.instance.ref('garage_door/status'),
  FirebaseDatabase.instance.ref('fan/status'),
  FirebaseDatabase.instance.ref('hood/status'),
  FirebaseDatabase.instance.ref('window_one/status'),
  FirebaseDatabase.instance.ref('window_two/status'),
  FirebaseDatabase.instance.ref('plug_in_one/status'),
  FirebaseDatabase.instance.ref('plug_in_two/status'),
];

List<Cards> myCards = [
  Cards(
    icon: const Icon(Icons.lightbulb_outline, color: Colors.white),
    title: "Home Light",
    index: 0,
  ),
  Cards(
    icon: const Icon(Icons.light, color: Colors.white),
    title: "Garage Light",
    index: 1,
  ),
  Cards(
    icon: const Icon(Icons.door_sliding_outlined, color: Colors.white),
    title: "Home Door",
    index: 2,
  ),
  Cards(
    icon: const Icon(Icons.garage_outlined, color: Colors.white),
    title: "Garage Door",
    index: 3,
  ),
  Cards(
    icon: const Icon(Icons.wind_power_outlined, color: Colors.white),
    title: "Fan",
    index: 4,
  ),
  Cards(
    icon: const Icon(FontAwesomeIcons.fan, color: Colors.white),
    title: "Hood",
    index: 5,
  ),
  Cards(
    icon: const Icon(Icons.sensor_window_outlined, color: Colors.white),
    title: "Window 1",
    index: 6,
  ),
  Cards(
    icon: const Icon(Icons.sensor_window_outlined, color: Colors.white),
    title: "Window 2",
    index: 7,
  ),
  Cards(
    icon: const Icon(Icons.power, color: Colors.white),
    title: "Plugin 1",
    index: 8,
  ),
  Cards(
    icon: const Icon(Icons.power, color: Colors.white),
    title: "Plugin 2",
    index: 9,
  )
];
