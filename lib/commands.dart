import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:future_tech/old_main.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:toggle_switch/toggle_switch.dart';

import 'dashBoard.dart';

class Commands extends StatefulWidget {
  const Commands({super.key});

  @override
  State<Commands> createState() => TextVoiceCommand();
}

class TextVoiceCommand extends State<Commands> {
  GlobalKey<FormState> key = GlobalKey();
  SpeechToText speech = SpeechToText();
  TextEditingController x = TextEditingController();
  Key textFieldKey = UniqueKey();
  bool isInitialized = false;
  String recognized = "";
  String selected_language = 'en_US';
  int? is_arabic = 0;
  int? index;
  double m = 70;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 50, 10, 0),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text(
              "Future Tech",
              style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: Colors.white),
            ),
            Icon(
              isListeningNotifier.value
                  ? Icons.mic_none_outlined
                  : Icons.mic_off_outlined,
              color: isListeningNotifier.value
                  ? const Color.fromARGB(221, 106, 139, 53)
                  : Colors.white,
              size: 25,
            ),
            ToggleSwitch(
              minWidth: 50.0,
              minHeight: 40.0,
              initialLabelIndex: is_arabic,
              cornerRadius: 20.0,
              activeFgColor: Colors.white,
              inactiveBgColor: Colors.grey,
              inactiveFgColor: Colors.white,
              totalSwitches: 2,
              labels: const ["EN", "AR"],
              iconSize: 30.0,
              activeBgColors: const [
                [
                  Color.fromARGB(221, 106, 139, 53),
                  Color.fromARGB(221, 106, 139, 53)
                ],
                [
                  Color.fromARGB(221, 106, 139, 53),
                  Color.fromARGB(221, 106, 139, 53)
                ]
              ],
              curve: Curves
                  .bounceInOut, // animate must be set to true when using custom curve
              onToggle: (index) {
                if (index != null) {
                  setState(() {
                    is_arabic = index;
                    is_arabic == 0
                        ? selected_language = 'en_US'
                        : selected_language = 'ar_SA';
                  });
                }
              },
            ),
          ]),
        ),
        displayCommand(),
        mic(),
        Form(
          key: key,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [textFeild()],
            ),
          ),
        ),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    initSpeechToText();
    for (int i = 0; i < refs.length; i++) {
      refs[i].onValue.listen((event) {});
    }
  }

  Future<void> initSpeechToText() async {
    bool available = await speech.initialize();
    if (available) {
      setState(() {
        isInitialized = true;
      });
    }
  }

  void startListening() {
    if (isInitialized) {
      speech.listen(
          onResult: (result) {
            setState(() {
              recognized = result.recognizedWords;
            });
          },
          localeId: selected_language);
      //----------------
      if (mounted) {
        setState(() {
          isListeningNotifier.value = true; // تحديث notifier
        });
      }
    }
  }

  void stopListening() {
    if (isListeningNotifier.value) {
      speech.stop();
      setState(() {
        isListeningNotifier.value = false; // تحديث notifier
      });
    }
  }

  void turnOn(int index) {
    try {
      refs[index].set(true).catchError((error) {});
      // ignore: empty_catches
    } catch (e) {}
  }

  void turnOff(int index) {
    try {
      refs[index].set(false).catchError((error) {});
      // ignore: empty_catches
    } catch (e) {}
  }

  void sendCommand(String command) {
    if (selected_language == 'en_US') {
      if (commandsOn.contains(command.toLowerCase())) {
        index = commandsOn.indexOf(command.toLowerCase());
        if (index != null) {
          statuses[index!] = true;
          turnOn(index!);
        }
      } else if (commandsOff.contains(command.toLowerCase())) {
        index = commandsOff.indexOf(command.toLowerCase());
        if (index != null) {
          statuses[index!] = false;
          turnOff(index!);
        }
      }
    } else {
      if (commandsArabicOn.contains(command.toLowerCase())) {
        index = commandsArabicOn.indexOf(command.toLowerCase());
        if (index != null) {
          statuses[index!] = true;
          turnOn(index!);
        }
      } else if (commandsArabicOff.contains(command.toLowerCase())) {
        index = commandsArabicOff.indexOf(command.toLowerCase());
        if (index != null) {
          statuses[index!] = false;
          turnOff(index!);
        }
      }
    }
  }

  Expanded textFeild() {
    return Expanded(
      child: TextFormField(
          key: textFieldKey,
          cursorColor: Colors.black,
          textDirection: is_arabic == 1 ? TextDirection.rtl : TextDirection.ltr,
          validator: (value) {
            if (value!.isEmpty ||
                commandsOn.contains(value) ||
                commandsArabicOff.contains(value) ||
                commandsArabicOn.contains(value) ||
                commandsOff.contains(value)) {
              return null;
            }
            return "Wrong Command";
          },
          onChanged: (value) {
            setState(() {
              key.currentState!.validate();
            });
          },
          controller: x,
          decoration: InputDecoration(
              fillColor: const Color.fromARGB(69, 0, 0, 0),
              filled: true,
              border: const OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: Colors.white, width: 3),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(
                  color: Color.fromARGB(221, 106, 139, 53),
                  width: 3,
                ),
              ),
              suffix: send()),
          style: const TextStyle(fontSize: 20, color: Colors.white)),
    );
  }

  Text displayCommand() {
    return Text(
      "\n  ${recognized.toLowerCase()}",
      style: TextStyle(
          fontSize: 30,
          color: commandsOn.contains(recognized.toLowerCase()) ||
                  commandsOff.contains(recognized.toLowerCase()) ||
                  commandsArabicOn.contains(recognized.toLowerCase()) ||
                  commandsArabicOff.contains(recognized.toLowerCase())
              ? Colors.white
              : Colors.red),
    );
  }

  Widget mic() {
    return GestureDetector(
      onTapDown: (details) {
        m = 90;
        startListening();
      },
      onTapUp: (details) {
        m = 70;
        stopListening();
        sendCommand(recognized);
      },
      child: Container(
        height: m,
        width: m,
        decoration: BoxDecoration(
            color: const Color.fromARGB(221, 106, 139, 53),
            borderRadius: BorderRadius.circular(50)),
        child: const Icon(
          Icons.mic,
          color: Colors.white,
          size: 30,
        ),
      ),
    );
  }

  Widget send() {
    return IconButton(
        onPressed: () => sendCommand(x.text),
        icon: const Icon(
          Icons.send,
          color: Colors.white,
          size: 30,
        ));
  }
}

List<String> commandsOn = [
  "open light of room",
  "open light of garage",
  "open door of room",
  "open door of garage",
  "open fan",
  "open hood",
  "open window 1",
  "open window 2",
  "open window one",
  "open window two",
  "connect plugin 1",
  "connect plugin 2"
];

List<String> commandsArabicOff = [
  "اغلق نور الغرفه",
  "اغلق نور الجراج",
  "اغلق باب الغرفه",
  "اغلق باب الجراج",
  "اغلق المروحه",
  "اغلق الشفاط",
  "اغلق شباك 1",
  "اغلق شباك 2",
  "اغلق فيشه 1",
  "اغلق فيشه 2"
];

List<String> commandsArabicOn = [
  "افتح نور الغرفه",
  "افتح نور الجراج",
  "افتح باب الغرفه",
  "افتح باب الجراج",
  "افتح المروحه",
  "افتح الشفاط",
  "افتح شباك 1",
  "افتح شباك 2",
  "افتح فيشه 1",
  "افتح فيشه 2"
];

List<String> commandsOff = [
  "close light of room",
  "close light of garage",
  "close door of room",
  "close door of garage",
  "close fan",
  "close hood",
  "close window 1",
  "close window 2",
  "close window one",
  "close window two",
  "disconnect plugin 1",
  "disconnect plugin 2"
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
