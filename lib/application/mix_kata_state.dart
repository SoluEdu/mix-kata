part of 'mix_kata_bloc.dart';

abstract class MixKataState {}

class InitialState extends MixKataState {}

class MixKataLoadedState extends MixKataState {
  final List<String> model;
  final int score;
  final int heart;
  final String answer;
  final String data;

  MixKataLoadedState({
    required this.model,
    required this.heart,
    required this.score,
    this.answer = '',
    required this.data,
  });
}

class MixKataWinState extends MixKataState {
  final int score;
  final int heart;
  final String difficulty;

  MixKataWinState({
    required this.heart,
    required this.score,
    required this.difficulty,
  });
}

class MixKataLoseState extends MixKataState {
  final int score;
  final int heart;
  final String difficulty;
  MixKataLoseState({
    required this.score,
    required this.heart,
    required this.difficulty,
  });
}
