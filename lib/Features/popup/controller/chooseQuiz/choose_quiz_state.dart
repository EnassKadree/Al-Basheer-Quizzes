part of 'choose_quiz_cubit.dart';

class ChooseQuizState 
{
  final Subject? selectedSubject;
  final Unit? selectedUnit;
  final Quiz? selectedQuiz;

  ChooseQuizState({this.selectedSubject, this.selectedUnit, this.selectedQuiz});

  ChooseQuizState copyWith
  ({
    Subject? selectedSubject,
    Unit? selectedUnit,
    Quiz? selectedQuiz,
    String? selectedDate,
    String? selectedTime
  }) 
  {
    return ChooseQuizState
    (
      selectedSubject: selectedSubject ?? this.selectedSubject,
      selectedUnit: selectedUnit ?? this.selectedUnit,
      selectedQuiz: selectedQuiz ?? this.selectedQuiz,
    );
  }
}