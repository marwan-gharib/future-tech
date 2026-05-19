import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../cubits/command_cubit.dart';
import '../widgets/command_input_field.dart';
import '../widgets/commands_header.dart';
import '../widgets/mic_button.dart';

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

  final ValueNotifier<bool> _isListeningNotifier = ValueNotifier<bool>(false);
  @override
  void initState() {
    super.initState();
    _initSpeechToText();
  }

  @override
  void dispose() {
    _textController.dispose();
    _isListeningNotifier.dispose();
    super.dispose();
  }

  Future<void> _initSpeechToText() async {
    PermissionStatus status = await Permission.microphone.request();

    if (status.isGranted) {
      bool available = await _speech.initialize();

      if (available && mounted) {
        setState(() {
          _isInitialized = true;
        });
      } else if (!available) {}
    } else {}
  }

  void _startListening() {
    if (_isInitialized) {
      context.read<CommandCubit>().clearRecognized();
      _speech.listen(
        onResult: (result) {
          context.read<CommandCubit>().updateRecognized(result.recognizedWords);
          if (mounted) setState(() {});
        },
        localeId: _selectedLanguage,
      );

      if (mounted) {
        setState(() {
          _isListeningNotifier.value = true;
        });
      }
    } else {}
  }

  void _stopListening() {
    if (_isListeningNotifier.value) {
      _speech.stop();
      setState(() {
        _isListeningNotifier.value = false;
      });
    } else {}
  }

  void _sendCommand(String command) {
    final commandCubit = context.read<CommandCubit>();
    commandCubit.sendCommand(command, language: _selectedLanguage);
    _textController.clear();
    _textFieldKey = UniqueKey();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommandsHeader(
          isArabic: _isArabic,
          isListeningNotifier: _isListeningNotifier,
          onToggle: (index) {
            if (index != null) {
              setState(() {
                _isArabic = index;
                _selectedLanguage = index == 0 ? 'en_US' : 'ar_SA';
              });
            }
          },
        ),
        BlocBuilder<CommandCubit, CommandState>(
          builder: (context, state) {
            Color textColor = Colors.white;
            if (state.status == CommandStatus.success) {
              textColor = Colors.green;
            } else if (state.status == CommandStatus.error) {
              textColor = Colors.red;
            }

            return Text(
              "\n  ${state.text}",
              style: TextStyle(
                fontSize: 30,
                color: textColor,
              ),
            );
          },
        ),
        ValueListenableBuilder<bool>(
          valueListenable: _isListeningNotifier,
          builder: (context, isListening, child) {
            return MicButton(
              isListening: isListening,
              onLongPressStart: (_) => _startListening(),
              onLongPressEnd: (_) {
                _stopListening();
                final commandCubit = context.read<CommandCubit>();
                _sendCommand(commandCubit.recognized);
              },
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Hold to record, release to send'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            );
          },
        ),
        Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(children: [
              CommandInputField(
                keyField: _textFieldKey,
                controller: _textController,
                isArabic: _isArabic == 1,
                onSend: _sendCommand,
              )
            ]),
          ),
        ),
      ],
    );
  }
}
