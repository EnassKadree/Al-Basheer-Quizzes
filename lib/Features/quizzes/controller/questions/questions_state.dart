part of 'questions_cubit.dart';

@immutable
sealed class QuestionsState {}

final class QuestionsInitial extends QuestionsState {}
final class QuestionsLoading extends QuestionsState {}
final class QuestionsFailure extends QuestionsState 
{
  final String message;

  QuestionsFailure(this.message);
}
final class QuestionsSuccess extends QuestionsState 
{
  final List<Question> questions;

  QuestionsSuccess(this.questions);
}
