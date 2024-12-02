
import 'package:albasheer/Core/functions/functions.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/components/something_went_wrong.dart';
import '../../../../Core/lists/lists.dart';
import '../../controller/questions/questions_cubit.dart';
import '../../controller/quiz/quiz_cubit.dart';
import 'questions_builder.dart';
import 'timer_builder.dart';

class QuizScreenBuilder extends StatelessWidget {
  const QuizScreenBuilder({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuestionsCubit, QuestionsState>(
      listener: (context, questionsState) {
        if(questionsState is QuestionsFailure)
        {
          Functions().showAlertDialog(context, false, questionsState.message);
        }
        if (questionsState is QuestionsSuccess) 
        {
          context.read<QuizCubit>().initializeQuestions(questionsState.questions);
        }
      },
      builder: (context, questionsState) 
      {
        final questions = questionsState is QuestionsSuccess
            ? questionsState.questions
            : Lists().dummyQuestions();
        if (questionsState is! QuestionsFailure) {
          return Skeletonizer(
            enabled: questionsState is QuestionsLoading,
            child: Column(
              children: [
                QuestionsBuilder(questions: questions),
                const TimerBuilder(),
              ],
            ),
          );
        }
        return Center(
          child: SomeThingWentWrongWidget(
            onPressed: () 
            {
              int quizId = context.read<QuizCubit>().quizId;
              context.read<QuestionsCubit>().getQuestions(quizId);
            },
          ),
        );
      },
    );
  }
}