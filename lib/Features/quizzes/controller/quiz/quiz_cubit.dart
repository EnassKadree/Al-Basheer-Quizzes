import 'dart:async';

import 'package:albasheer/Features/app/model/choice.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../app/model/questions.dart';
import '../add_quiz/add_quiz_cubit.dart';

part 'quiz_state.dart';

class QuizCubit extends BaseCubit<QuizState> {
  final int quizId;
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  

  QuizCubit({required this.quizId})
      : super(
          QuizState(
            currentQuestionIndex: 0,
            totalQuestions: 0,
            elapsedTime: Duration.zero,
            mark: 0,
            questions: [],
          ),
        );

  void initializeQuestions(List<Question> questions) {
    emit(state.copyWith(
      questions: questions,
      totalQuestions: questions.length,
      currentQuestionIndex: 0,
      mark: 0,
      elapsedTime: Duration.zero,
    ));
    _stopwatch.reset();
    _stopwatch.start();
    _startTimer();
  }

  void submitAnswer(bool isCorrect, BuildContext context) {
    if (isCorrect) {
      emit(state.copyWith(mark: state.mark + 1));
    }
    nextQuestion(context, );
  }

  void nextQuestion(BuildContext context) {
    if (state.currentQuestionIndex < state.questions.length -1 ) {
      emit(state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1));
    } else {
      endQuiz(context);
    }
  }

  void selectChoice(Choice choice) {
    emit(state.copyWith(selectedChoice: choice));
  }

  void submitSelectedChoice(BuildContext context) {
    if (state.selectedChoice != null) {
      submitAnswer(state.selectedChoice!.isTrue ?? false, context);
      emit(state.copyWith(selectedChoice: null));
    }
  }

  void _startTimer() {
    _timer?.cancel(); 
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateElapsedTime();
    });
  }

  void _updateElapsedTime() {
    emit(state.copyWith(elapsedTime: _stopwatch.elapsed));
  }

  void endQuiz(BuildContext context) {
    _stopwatch.stop();
    _timer?.cancel();
    emit(state.copyWith(elapsedTime: _stopwatch.elapsed));
    
    context.read<AddQuizCubit>().addQuiz(
    mark: state.mark,
    quizId: quizId,
    time: state.elapsedTime.inSeconds
  );
  }

  void resetQuiz() {
    _stopwatch.stop();
    _timer?.cancel();
    emit(state.copyWith(
      currentQuestionIndex: 0,
      mark: 0,
      elapsedTime: Duration.zero,
    ));
    _stopwatch.reset();
  }

  @override
  Future<void> close() {
    _stopwatch.stop();
    _timer?.cancel();
    return super.close();
  }
}