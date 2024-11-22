part of 'important_subjects_cubit.dart';

@immutable
sealed class ImportantSubjectsState {}

final class ImportantSubjectsInitial extends ImportantSubjectsState {}
final class ImportantSubjectsLoading extends ImportantSubjectsState {}
final class ImportantSubjectsFailure extends ImportantSubjectsState 
{
  final String message;

  ImportantSubjectsFailure(this.message);
}
final class ImportantSubjectsSuccess extends ImportantSubjectsState 
{
  final List<Subject> subjects;

  ImportantSubjectsSuccess(this.subjects);
}
