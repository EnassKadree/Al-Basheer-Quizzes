import 'package:albasheer/Features/app/model/choice.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../app/model/questions.dart';

part 'quiz_state.dart';


class QuizCubit extends BaseCubit<QuizState> {
  final int quizId;
  late final Stopwatch _stopwatch;

  QuizCubit({required this.quizId})
      : super(QuizState(
          currentQuestionIndex: 0,
          totalQuestions: 0,
          elapsedTime: Duration.zero,
          mark: 0,
          questions: [],
        )) {
    _stopwatch = Stopwatch();
  }

    void initializeQuestions(List<Question> questions) {
    emit(state.copyWith(
      questions: questions,
      totalQuestions: questions.length,
    ));
    _stopwatch.start();
  }

  void submitAnswer(bool isCorrect) {
    if (isCorrect) {
      emit(state.copyWith(mark: state.mark + 1));
    }
    nextQuestion();
  }

  void nextQuestion() {
    if (state.currentQuestionIndex < state.questions.length - 1) {
      emit(state.copyWith(currentQuestionIndex: state.currentQuestionIndex + 1));
    } else {
      _stopwatch.stop();
      emit(state.copyWith(elapsedTime: _stopwatch.elapsed));
    }
  }

  void selectChoice(Choice choice) {
  emit(state.copyWith(selectedChoice: choice));
  }

  void submitSelectedChoice() {
  if (state.selectedChoice != null) 
  {
    submitAnswer(state.selectedChoice!.isTrue!);
    emit(state.copyWith(selectedChoice: null));
  }
}

  // Future<void> submitQuiz() async 
  // {
  //   final submissionData = {
  //     "quiz_id": quizId,
  //     "mark": state.mark,
  //     "time_taken": state.elapsedTime.inSeconds,
  //   };

  //   emit(state.copyWith(isLoading: true, hasError: false));
  //   try {
  //     final url = Uri.parse('https://your-api-endpoint.com/submit-quiz');
  //     final response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode(submissionData),
  //     );

  //     if (response.statusCode == 200) {
  //       emit(state.copyWith(isLoading: false));
  //     } else {
  //       emit(state.copyWith(isLoading: false, hasError: true));
  //     }
  //   } catch (e) {
  //     emit(state.copyWith(isLoading: false, hasError: true));
  //   }
  // }
}
