
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/constants/styles_constants.dart';
import '../../../app/model/passed_quiz.dart';
import '../../controller/passedQuizzes/passed_quizzes_cubit.dart';
import 'passed_quiz_card.dart';

class PassedQuizzesList extends StatelessWidget {
  const PassedQuizzesList({
    super.key,
    required this.quizzes, required this.state,
  });

  final List<PassedQuiz> quizzes;
  final PassedQuizzesState state;

  @override
  Widget build(BuildContext context) {
    if(quizzes.isNotEmpty)
    {
      return Skeletonizer
      (
        enabled: state is PassedQuizzesLoading,
        child: ListView.builder
        (
          reverse: true,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: quizzes.length,
          itemBuilder: (context, index)
          {
            if(quizzes.isNotEmpty)
            {return PassedQuizCard(quiz: quizzes[index],).staggerListVertical(index);}
            return null;
          }
        )
      );
    }
    return Center(child: Text('لم تقم بإنهاء أي امتحانات بعد', style: StylesConsts.listTileTrailing.copyWith(fontSize: 16),),);
  }
}
