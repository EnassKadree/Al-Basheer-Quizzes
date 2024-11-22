
import 'package:albasheer/Features/home/controller/lastQuizzes/last_quizzes_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/components/something_went_wrong.dart';
import '../../../../Core/functions/functions.dart';
import '../../../../Core/lists/lists.dart';
import '../../../app/model/last_quiz.dart';
import 'last_quizzes_list_view.dart';

class LastQuizzesList extends StatelessWidget {
  const LastQuizzesList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return 
    BlocConsumer<LastQuizzesCubit, LastQuizzesState>(
      listener: (context, state)
      {
        if(state is LastQuizzesFailure)
        {
          Functions().showAlertDialog(context, false, state.message);
        }
      },
      builder: (context, state) 
      {
        if(state is! LastQuizzesFailure)
        {
          List<LastQuiz> lastQuizzes = state is LastQuizzesSuccess? state.lastQuizzes : Lists().dummyLastQuizzes();
          return Skeletonizer
          (
            enabled: state is LastQuizzesLoading, 
            child: LastQuizzesListView(count: getCount(lastQuizzes), quizzes: lastQuizzes));
        }
        return SomeThingWentWrongWidget(onPressed: () {context.read<LastQuizzesCubit>().getLastQuizzes();},);
      }
    );
  }

  int getCount(List<LastQuiz> lastQuizzes) 
  {
    final int totalCount = lastQuizzes.length;
    final int count;
    if(totalCount >= 3)
    {count = 3;}
    else {count = totalCount;}
    return count;
  }
}
