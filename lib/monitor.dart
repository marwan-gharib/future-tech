import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:firebase_database/firebase_database.dart';

class Monitor extends StatefulWidget {
  const Monitor({super.key});

  @override
  State<Monitor> createState() => _MonitorDisplay();
}

List<String> analogValues = ["0", "0", "0"];

class _MonitorDisplay extends State<Monitor> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Custom("Gas", (double.parse(analogValues[0])) / 100, '%'),
        Custom("Tempereture", (((double.parse(analogValues[1])) + 40) / 120),
            '°C'),
        Custom("Humidity", (double.parse(analogValues[2])) / 100, '%'),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    _setupRealtimeListener(); // Call the function to get the data when the widget is initialized
  }

  void _setupRealtimeListener() {
    // Listen to the value changes in Firebase in real-time
    for (int i = 0; i < refs.length; i++) {
      refs[i].onValue.listen((DatabaseEvent event) {
        final data = event.snapshot.value;
        setState(() {
          analogValues[i] = data.toString();
        });
      });
    }
  }
}

Expanded Custom(String text, double percent, String mark) {
  return Expanded(
      child: SizedBox(
    width: 900,
    child: Card(
      color: const Color.fromARGB(225, 0, 0, 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CircularPercentIndicator(
            radius: 70,
            lineWidth: 9,
            percent: percent,
            center: Text(
              "${mark == '°C' ? (double.parse(analogValues[1])).toStringAsFixed(2) : (percent * 100).toStringAsFixed(2)}$mark",
              style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: Colors.white),
            ),
            progressColor: const Color.fromARGB(221, 106, 139, 53),
            backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          ),
          Text(
            text,
            style: const TextStyle(
                fontSize: 23, color: Colors.white, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    ),
  ));
}

final List<DatabaseReference> refs = [
  FirebaseDatabase.instance.ref().child('mq9/value'),
  FirebaseDatabase.instance.ref().child('temp/value'),
  FirebaseDatabase.instance.ref().child('humidity/value')
];
