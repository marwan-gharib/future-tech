part of 'command_cubit.dart';

enum CommandStatus { idle, listening, success, error }

class CommandState extends Equatable {
  final CommandStatus status;
  final String text;
  final String message;

  const CommandState({
    this.status = CommandStatus.idle,
    this.text = "",
    this.message = "",
  });

  CommandState copyWith({
    CommandStatus? status,
    String? text,
    String? message,
  }) {
    return CommandState(
      status: status ?? this.status,
      text: text ?? this.text,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [status, text, message];
}
