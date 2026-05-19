import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/device_usecases.dart';

part 'command_state.dart';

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

class CommandCubit extends Cubit<CommandState> {
  final ToggleDeviceUseCase toggleDeviceUseCase;
  int? _commandIndex;

  CommandCubit({required this.toggleDeviceUseCase}) : super(const CommandState());

  String get recognized => state.text;

  void updateRecognized(String text) {
    emit(state.copyWith(status: CommandStatus.listening, text: text));
  }

  Future<void> sendCommand(String command, {String language = 'en_US'}) async {
    if (command.isEmpty) {
      emit(state.copyWith(
        status: CommandStatus.error,
        message: "Command is empty",
      ));
      return;
    }

    try {
      bool isValid = isValidCommand(command, language);
      if (!isValid) {
        emit(state.copyWith(
          status: CommandStatus.error,
          text: command,
          message: "Invalid command or wrong language",
        ));
        return;
      }

      if (language == 'en_US') {
        if (commandsOn.contains(command.toLowerCase())) {
          _commandIndex = commandsOn.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await toggleDeviceUseCase.call(_commandIndex!, true);
            emit(state.copyWith(status: CommandStatus.success, text: command));
          }
        } else if (commandsOff.contains(command.toLowerCase())) {
          _commandIndex = commandsOff.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await toggleDeviceUseCase.call(_commandIndex!, false);
            emit(state.copyWith(status: CommandStatus.success, text: command));
          }
        }
      } else {
        if (commandsArabicOn.contains(command.toLowerCase())) {
          _commandIndex = commandsArabicOn.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await toggleDeviceUseCase.call(_commandIndex!, true);
            emit(state.copyWith(status: CommandStatus.success, text: command));
          }
        } else if (commandsArabicOff.contains(command.toLowerCase())) {
          _commandIndex = commandsArabicOff.indexOf(command.toLowerCase());
          if (_commandIndex != null) {
            await toggleDeviceUseCase.call(_commandIndex!, false);
            emit(state.copyWith(status: CommandStatus.success, text: command));
          }
        }
      }
    } catch (e) {
      emit(state.copyWith(status: CommandStatus.error, message: e.toString()));
    }
  }

  void clearRecognized() {
    emit(const CommandState());
  }

  bool isValidCommand(String command, String language) {
    final lower = command.toLowerCase();
    if (language == 'en_US') {
      return commandsOn.contains(lower) || commandsOff.contains(lower);
    } else {
      return commandsArabicOn.contains(lower) || commandsArabicOff.contains(lower);
    }
  }
}
