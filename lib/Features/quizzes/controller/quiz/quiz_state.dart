part of 'quiz_cubit.dart';

class QuizState {
  final int currentQuestionIndex;
  final int totalQuestions;
  final Duration elapsedTime;
  final int mark;
  final List<Question> questions;
  final Choice? selectedChoice;

  QuizState({
    required this.currentQuestionIndex,
    required this.totalQuestions,
    required this.elapsedTime,
    required this.mark,
    required this.questions,
    this.selectedChoice,
  });

  QuizState copyWith({
    int? currentQuestionIndex,
    int? totalQuestions,
    Duration? elapsedTime,
    int? mark,
    List<Question>? questions,
    Choice? selectedChoice,
  }) {
    return QuizState(
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      elapsedTime: elapsedTime ?? this.elapsedTime,
      mark: mark ?? this.mark,
      questions: questions ?? this.questions,
      selectedChoice: selectedChoice ?? this.selectedChoice,
    );
  }
}
