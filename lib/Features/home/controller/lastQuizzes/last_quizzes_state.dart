part of 'last_quizzes_cubit.dart';

@immutable
sealed class LastQuizzesState {}

final class LastQuizzesInitial extends LastQuizzesState {}
final class LastQuizzesLoading extends LastQuizzesState {}
final class LastQuizzesFailure extends LastQuizzesState 
{
  final String message;

  LastQuizzesFailure(this.message);
}
final class LastQuizzesSuccess extends LastQuizzesState 
{
  final List<LastQuiz> lastQuizzes;

  LastQuizzesSuccess(this.lastQuizzes);
}
