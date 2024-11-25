part of 'add_quiz_cubit.dart';

@immutable
sealed class AddQuizState {}

final class AddQuizInitial extends AddQuizState {}
final class AddQuizLoading extends AddQuizState {}
final class AddQuizSuccess extends AddQuizState 
{
  final Map<String,dynamic> response;

  AddQuizSuccess(this.response);
}
final class AddQuizFailure extends AddQuizState 
{
  final String message;

  AddQuizFailure(this.message);
}
