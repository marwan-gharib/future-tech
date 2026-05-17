import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../presentation/cubits/command_cubit.dart';

/// Global notifier for listening state - preserved from original for consistency
ValueNotifier<bool> isListeningNotifier = ValueNotifier<bool>(false);

class Commands extends StatefulWidget {
  const Commands({super.key});

  @override
  State<Commands> createState() => _CommandsPageState();
}

class _CommandsPageState extends State<Commands> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  final SpeechToText _speech = SpeechToText();
  final TextEditingController _textController = TextEditingController();
  Key _textFieldKey = UniqueKey();
  bool _isInitialized = false;
  String _selectedLanguage = 'en_US';
  int? _isArabic = 0;

  @override
  void initState() {
    super.initState();
    _initSpeechToText();
  }

  @override
  void dispose() {
    _textController.dispose();
    isListeningNotifier.dispose();
    super.dispose();
  }

  Future<void> _initSpeechToText() async {
    bool available = await _speech.initialize();
    if (available && mounted) {
      setState(() {
        _isInitialized = true;
      });
    }
  }

  void _startListening() {
    if (_isInitialized) {
      _speech.listen(
        onResult: (result) {
          context.read<CommandCubit>().updateRecognized(result.recognizedWords);
          if (mounted) {
            setState(() {});
          }
        },
        localeId: _selectedLanguage,
      );

      if (mounted) {
        setState(() {
          isListeningNotifier.value = true;
        });
      }
    }
  }

  void _stopListening() {
    if (isListeningNotifier.value) {
      _speech.stop();
      setState(() {
        isListeningNotifier.value = false;
      });
    }
  }

  void _sendCommand(String command) {
    final commandCubit = context.read<CommandCubit>();
    commandCubit.sendCommand(command, language: _selectedLanguage);
    _textController.clear();
    _textFieldKey = UniqueKey();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 50, 10, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Future Tech",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: isListeningNotifier,
                builder: (context, isListening, _) {
                  return Icon(
                    isListening
                        ? Icons.mic_none_outlined
                        : Icons.mic_off_outlined,
                    color: isListening
                        ? const Color.fromARGB(221, 106, 139, 53)
                        : Colors.white,
                    size: 25,
                  );
                },
              ),
              ToggleSwitch(
                minWidth: 50.0,
                minHeight: 40.0,
                initialLabelIndex: _isArabic,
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
                curve: Curves.bounceInOut,
                onToggle: (index) {
                  if (index != null) {
                    setState(() {
                      _isArabic = index;
                      _selectedLanguage = index == 0 ? 'en_US' : 'ar_SA';
                    });
                  }
                },
              ),
            ],
          ),
        ),
        BlocBuilder<CommandCubit, CommandState>(
          builder: (context, state) {
            final commandCubit = context.read<CommandCubit>();
            return Text(
              "\n  ${commandCubit.recognized.toLowerCase()}",
              style: TextStyle(
                fontSize: 30,
                color: _isValidCommand(commandCubit.recognized)
                    ? Colors.white
                    : Colors.red,
              ),
            );
          },
        ),
        _buildMicButton(),
        Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [_buildTextField()],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMicButton() {
    return GestureDetector(
      onTapDown: (_) => _startListening(),
      onTapUp: (_) {
        _stopListening();
        final commandCubit = context.read<CommandCubit>();
        _sendCommand(commandCubit.recognized);
      },
      child: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          color: const Color.fromARGB(221, 106, 139, 53),
          borderRadius: BorderRadius.circular(50),
        ),
        child: const Icon(
          Icons.mic,
          color: Colors.white,
          size: 30,
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return Expanded(
      child: TextFormField(
        key: _textFieldKey,
        cursorColor: Colors.black,
        textDirection: _isArabic == 1 ? TextDirection.rtl : TextDirection.ltr,
        validator: (value) {
          if (value!.isEmpty || _isValidCommand(value)) {
            return null;
          }
          return "Wrong Command";
        },
        onChanged: (value) {
          setState(() {
            _formKey.currentState!.validate();
          });
        },
        controller: _textController,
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
          suffix: IconButton(
            onPressed: () => _sendCommand(_textController.text),
            icon: const Icon(
              Icons.send,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }

  bool _isValidCommand(String command) {
    final lowerCommand = command.toLowerCase();
    return commandsOn.contains(lowerCommand) ||
        commandsOff.contains(lowerCommand) ||
        commandsArabicOn.contains(lowerCommand) ||
        commandsArabicOff.contains(lowerCommand);
  }
}

// Command lists - exact same as in command_cubit.dart
const List<String> commandsOn = [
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

const List<String> commandsOff = [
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

const List<String> commandsArabicOn = [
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

const List<String> commandsArabicOff = [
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
