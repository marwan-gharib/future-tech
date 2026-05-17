import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/cubits/device_cubit.dart';

part 'command_state.dart';

/// Command lists - exact same as original commands.dart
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

/// Cubit for command processing - handles voice and text commands
class CommandCubit extends Cubit<CommandState> {
  final DeviceCubit deviceCubit;

  String _recognized = "";
  int? _commandIndex;

  CommandCubit({required this.deviceCubit}) : super(const CommandInitial());

  String get recognized => _recognized;

  /// Update recognized text/voice - preserves original state update
  void updateRecognized(String text) {
    _recognized = text;
    emit(CommandListening(text));
  }

  /// Send command - exact same logic as original sendCommand()
  Future<void> sendCommand(String command, {String language = 'en_US'}) async {
    try {
      emit(CommandProcessing(command));

      if (language == 'en_US') {
        if (commandsOn.contains(command.toLowerCase())) {
          _commandIndex = commandsOn.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await deviceCubit.turnOnDevice(_commandIndex!);
            emit(CommandSuccess(command));
          }
        } else if (commandsOff.contains(command.toLowerCase())) {
          _commandIndex = commandsOff.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await deviceCubit.turnOffDevice(_commandIndex!);
            emit(CommandSuccess(command));
          }
        } else {
          emit(const CommandError("Invalid command"));
        }
      } else {
        if (commandsArabicOn.contains(command.toLowerCase())) {
          _commandIndex = commandsArabicOn.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await deviceCubit.turnOnDevice(_commandIndex!);
            emit(CommandSuccess(command));
          }
        } else if (commandsArabicOff.contains(command.toLowerCase())) {
          _commandIndex = commandsArabicOff.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await deviceCubit.turnOffDevice(_commandIndex!);
            emit(CommandSuccess(command));
          }
        } else {
          emit(const CommandError("Invalid command"));
        }
      }
    } catch (e) {
      emit(CommandError(e.toString()));
    }
  }

  /// Clear recognized text
  void clearRecognized() {
    _recognized = "";
    emit(const CommandInitial());
  }
}
