part of 'classes_cubit.dart';

@immutable
sealed class ClassesState {}

final class ClassesInitial extends ClassesState {}
final class ClassesLoading extends ClassesState {}
final class ClassesFailure extends ClassesState 
{
  final String message;

  ClassesFailure(this.message);
}
final class ClassesSuccess extends ClassesState 
{
  final List<SchoolClass> classes;

  ClassesSuccess(this.classes);
}
