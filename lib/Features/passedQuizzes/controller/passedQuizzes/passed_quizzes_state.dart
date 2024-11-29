part of 'passed_quizzes_cubit.dart';

@immutable
sealed class PassedQuizzesState {}

final class PassedQuizzesInitial extends PassedQuizzesState {}
final class PassedQuizzesLoading extends PassedQuizzesState {}
final class PassedQuizzesSuccess extends PassedQuizzesState 
{
  final List<PassedQuiz> quizzes;

  PassedQuizzesSuccess(this.quizzes);
}
final class PassedQuizzesFailure extends PassedQuizzesState 
{
  final String message;

  PassedQuizzesFailure(this.message);
}
