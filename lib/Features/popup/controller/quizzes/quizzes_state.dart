part of 'quizzes_cubit.dart';

@immutable
sealed class QuizzesState {}

final class QuizzesInitial extends QuizzesState {}
final class QuizzesLoading extends QuizzesState {}
final class QuizzesSuccess extends QuizzesState 
{
  final List<Quiz> quizzes;

  QuizzesSuccess(this.quizzes);
}
final class QuizzesFailure extends QuizzesState 
{
  final String message;

  QuizzesFailure(this.message);
}
