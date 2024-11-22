import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/app/model/quiz.dart';
import 'package:albasheer/Features/popup/controller/quizzes/quizzes_cubit.dart';
import 'package:albasheer/Features/popup/view/components/popup/custom_list_view.dart';
import 'package:albasheer/Features/popup/view/components/popup/quiz_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../Core/components/something_went_wrong.dart';
import '../../../../../Core/lists/lists.dart';
import '../../../controller/chooseQuiz/choose_quiz_cubit.dart';


class ThirdStepPopUp extends StatelessWidget {
  const ThirdStepPopUp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final chooseQuizCubit = context.read<ChooseQuizCubit>();
    context.read<QuizzesCubit>().getQuizzes(chooseQuizCubit.state.selectedUnit!.id!);
    return BlocBuilder<QuizzesCubit, QuizzesState>(
      builder: (context, state) 
      {
        if(state is! QuizzesFailure)
        {
          List<Quiz> quizzes = state is QuizzesSuccess? state.quizzes : Lists().dummyQuizzes();
          return Skeletonizer
          (
            enabled: state is QuizzesLoading,
            child: CustomAnimationListView
            (
              scrollController: ScrollController(),
              isScrollable: true,
              paddingVertical: 8,
              separatedSize: 8,
              itemCount: quizzes.length,
              itemBuilder: (context, index) {
                return QuizButton(quiz: quizzes[index]).staggerListVertical(index);
              },
            ),
          ).mainPadding;
        }
        return SomeThingWentWrongWidget(onPressed: (){context.read<QuizzesCubit>().getQuizzes(chooseQuizCubit.state.selectedUnit!.id!);});
      },
    );
  }
}
