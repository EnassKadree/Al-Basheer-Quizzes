
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Core/components/something_went_wrong.dart';
import '../../../../Core/functions/functions.dart';
import '../../../../Core/lists/lists.dart';
import '../../../app/model/passed_quiz.dart';
import '../../controller/passedQuizzes/passed_quizzes_cubit.dart';
import 'passed_quizzes_list.dart';

class PassedQuizzesListBuilder extends StatelessWidget {
  const PassedQuizzesListBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PassedQuizzesCubit, PassedQuizzesState>
    (
      listener: (context, state) 
      {
        if(state is PassedQuizzesFailure)
        {
          Functions().showAlertDialog(context, false, state.message);
        }
      },
      builder: (context, state) 
      {
        if(state is! PassedQuizzesFailure)
        {
          List<PassedQuiz> quizzes = state is PassedQuizzesSuccess? state.quizzes : Lists().dummyPassedQuizzes();
          return PassedQuizzesList(quizzes: quizzes, state: state);
        }
        return SomeThingWentWrongWidget(onPressed: ()
        {
          context.read<PassedQuizzesCubit>().getQuizzes();
        });
      },
    );
  }
}
