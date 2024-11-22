part of 'subjects_cubit.dart';

@immutable
sealed class SubjectsState {}

final class SubjectsInitial extends SubjectsState {}
final class SubjectsLoading extends SubjectsState {}
final class SubjectsSuccess extends SubjectsState 
{
  final List<Subject> subjects;

  SubjectsSuccess(this.subjects);
}
final class SubjectsFailure extends SubjectsState 
{
  final String message;

  SubjectsFailure(this.message);
}
