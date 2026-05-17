part of 'command_cubit.dart';

sealed class CommandState extends Equatable {
  const CommandState();

  @override
  List<Object> get props => [];
}

class CommandInitial extends CommandState {
  const CommandInitial();
}

class CommandListening extends CommandState {
  final String recognized;

  const CommandListening(this.recognized);

  @override
  List<Object> get props => [recognized];
}

class CommandProcessing extends CommandState {
  final String command;

  const CommandProcessing(this.command);

  @override
  List<Object> get props => [command];
}

class CommandSuccess extends CommandState {
  final String command;

  const CommandSuccess(this.command);

  @override
  List<Object> get props => [command];
}

class CommandError extends CommandState {
  final String message;

  const CommandError(this.message);

  @override
  List<Object> get props => [message];
}
