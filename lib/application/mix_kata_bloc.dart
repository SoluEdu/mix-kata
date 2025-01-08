import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:mix_kata/infrastructure/highscore_database.dart';
import 'package:mix_kata/infrastructure/local_database.dart';

part 'mix_kata_event.dart';
part 'mix_kata_state.dart';

class MixKataBloc extends Bloc<MixKataEvent, MixKataState> {
  final Random random = Random();
  static const int _initialHearts = 4;
  int _currentHearts = _initialHearts;
  final MixKataHighScoreDatabase database;
  MixKataBloc(this.database) : super(InitialState()) {
    on<StartGameEvent>(_startGame);
    on<SelectTextEvent>(_selectedText);
    on<DeleteTextEvent>(_deletedText);
    on<CheckAnswerEvent>(_checkAnswer);
    on<ResetEvent>(_reset);
  }

  void _startGame(StartGameEvent event, Emitter<MixKataState> emit) {
    _generateNewRound(emit, 0);
  }

  void _generateNewRound(Emitter<MixKataState> emit, int score) {
    final selectedWord =
        MixKataModelData[random.nextInt(MixKataModelData.length)].name;
    final splitWords = _splitWord(selectedWord);

    final randomTexts = List.generate(
      12 - splitWords.length,
      (_) => _generateRandomString(random, 2 + random.nextInt(2)),
    );

    final allTexts = [...splitWords, ...randomTexts]..shuffle(random);
    emit(MixKataLoadedState(
      model: allTexts,
      heart: _currentHearts,
      score: score,
      data: selectedWord,
    ));
  }

  void _selectedText(SelectTextEvent event, Emitter<MixKataState> emit) {
    if (state is MixKataLoadedState) {
      final currentState = state as MixKataLoadedState;
      final selectedWord = currentState.answer + event.selectText;
      emit(MixKataLoadedState(
        model: currentState.model,
        heart: _currentHearts,
        score: currentState.score,
        answer: selectedWord,
        data: currentState.data,
      ));
    }
  }

  void _deletedText(DeleteTextEvent event, Emitter<MixKataState> emit) {
    if (state is MixKataLoadedState) {
      final currentState = state as MixKataLoadedState;
      final selectedWord =
          currentState.answer.replaceFirst(currentState.answer, "");
      emit(MixKataLoadedState(
        model: currentState.model,
        heart: _currentHearts,
        score: currentState.score,
        answer: selectedWord,
        data: currentState.data,
      ));
    }
  }

  void _checkAnswer(CheckAnswerEvent event, Emitter<MixKataState> emit) async {
    if (state is MixKataLoadedState) {
      final currentState = state as MixKataLoadedState;

      if (currentState.answer == currentState.data) {
        _generateNewRound(emit, currentState.score + 1);

        if (event.difficulty == 'Easy' && currentState.score > 4 ||
            event.difficulty == 'Normal' && currentState.score > 9 ||
            event.difficulty == 'Hard' && currentState.score > 14) {
          emit(MixKataWinState(
            heart: _currentHearts,
            score: currentState.score,
            difficulty: event.difficulty,
          ));
          await database.insertScore(
              _currentHearts, currentState.score, event.difficulty);
        }
      } else {
        _currentHearts -= 1;
        if (_currentHearts == 0) {
          emit(MixKataLoseState(
            score: currentState.score,
            difficulty: event.difficulty,
            heart: _currentHearts,
          ));
          await database.insertScore(
              _currentHearts, currentState.score, event.difficulty);
        } else {
          emit(MixKataLoadedState(
            model: currentState.model,
            heart: _currentHearts,
            score: currentState.score,
            answer: '',
            data: currentState.data,
          ));
        }
      }
    }
  }

  void _reset(ResetEvent event, Emitter<MixKataState> emit) {
    emit(InitialState());
    _currentHearts = _initialHearts;
    _generateNewRound(emit, 0);
  }

  List<String> _splitWord(String word) {
    List<String> parts = [];
    int index = 0;
    while (index < word.length) {
      int partLength = 2 + Random().nextInt(2);
      parts.add(word.substring(
          index, index + partLength.clamp(0, word.length - index)));
      index += partLength;
    }
    return parts;
  }

  String _generateRandomString(Random random, int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz';
    return List.generate(length, (_) => chars[random.nextInt(chars.length)])
        .join();
  }
}
