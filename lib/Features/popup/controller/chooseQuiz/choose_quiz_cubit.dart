import 'package:albasheer/Features/app/model/subject.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../app/model/quiz.dart';
import '../../../app/model/unit.dart';

part 'choose_quiz_state.dart';

class ChooseQuizCubit extends BaseCubit<ChooseQuizState> 
{
  ChooseQuizCubit() : super(ChooseQuizState());
  
  void updateSubject(Subject? subject) 
  {
    if(subject != null)
    { 
      emit(state.copyWith(selectedSubject: subject));
    }
  }
  void updateUnit(Unit? unit) 
  {
    if(unit != null)
    { 
      emit(state.copyWith(selectedUnit: unit));
    }
  }
  void updateQuiz(Quiz? quiz) 
  {
    if(quiz != null)
    { 
      emit(state.copyWith(selectedQuiz: quiz));
    }
  }
}
