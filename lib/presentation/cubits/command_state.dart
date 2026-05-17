part of 'command_cubit.dart';

/// Command state hierarchy for voice/text commands
sealed class CommandState extends Equatable {
  const CommandState();

  @override
  List<Object> get props => [];
}

/// Initial state
class CommandInitial extends CommandState {
  const CommandInitial();
}

/// Listening state
class CommandListening extends CommandState {
  final String recognized;

  const CommandListening(this.recognized);

  @override
  List<Object> get props => [recognized];
}

/// Processing command state
class CommandProcessing extends CommandState {
  final String command;

  const CommandProcessing(this.command);

  @override
  List<Object> get props => [command];
}

/// Command processed successfully
class CommandSuccess extends CommandState {
  final String command;

  const CommandSuccess(this.command);

  @override
  List<Object> get props => [command];
}

/// Command error state
class CommandError extends CommandState {
  final String message;

  const CommandError(this.message);

  @override
  List<Object> get props => [message];
}
