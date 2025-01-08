part of 'mix_kata_bloc.dart';

abstract class MixKataEvent {}

class StartGameEvent extends MixKataEvent {}

class SelectTextEvent extends MixKataEvent {
  final String selectText;
  SelectTextEvent(this.selectText);
}

class DeleteTextEvent extends MixKataEvent {}

class CheckAnswerEvent extends MixKataEvent {
  final String answer;
  final String difficulty;
  CheckAnswerEvent(this.answer, this.difficulty);
}

class CheckWinEvent extends MixKataEvent {}

class ResetEvent extends MixKataEvent {}
