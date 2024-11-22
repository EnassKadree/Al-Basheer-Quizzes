
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/app/model/last_quiz.dart';
import 'package:albasheer/Features/home/view/components/last_quiz_container.dart';
import 'package:flutter/material.dart';


class LastQuizzesListView extends StatelessWidget 
{
  const LastQuizzesListView({
    super.key,
    required this.count, required this.quizzes,
  });
  final List<LastQuiz> quizzes; 
  final int count;

  @override
  Widget build(BuildContext context) {
    if(quizzes.isNotEmpty)
    {
      return ListView.builder
      (
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: count,
        itemBuilder: (context, index) 
        {
          return LastQuizContainer(quiz: quizzes[index], index: index,);
        }
      );
    }
    else {return const Text('لا يوجد امتحانات بعد!', style: StylesConsts.tabText,);}
  }
}
