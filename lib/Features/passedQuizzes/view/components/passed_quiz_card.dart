
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/functions/functions.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/styles_constants.dart';
import '../../../app/model/passed_quiz.dart';

class PassedQuizCard extends StatelessWidget {
  const PassedQuizCard({
    super.key, required this.quiz,
  });
  final PassedQuiz quiz;

  @override
  Widget build(BuildContext context) {
    return Padding
    (
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Container
      (
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration
        (
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: AppColors.greyColor.withOpacity(.3))
        ),
        child: ListTile
        (
          title: Text
          (
            '${quiz.subjectName} - ${quiz.unitName}', 
            style: StylesConsts.listTileTitle,
          ),
          subtitle: Text('الاختبار رقم ${quiz.quizOrder}', style: StylesConsts.listTileContent,),
          trailing: Column
          (
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: 
            [
              Container
              (
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration
                (
                  borderRadius: BorderRadius.circular(32),
                  color: getEvaluationColor(quiz).withOpacity(.3)
                ),
                child: Text('${quiz.mark}  / ${quiz.fullMark}')
              ),
              4.spaceH,
              Text('الوقت: ${Functions().formatSeconds(quiz.time ?? 0)}', style: StylesConsts.listTileTrailing,)
            ],
          ),
        ),
      ),
    );
  }

  Color getEvaluationColor(PassedQuiz quiz)
  {
    double percentage = (quiz.mark ?? 0) * 100 / (quiz.fullMark ?? 100);
    if(percentage > 80)
    { return Colors.green; }
    else if(percentage > 50)
    { return Colors.yellow; }
    else
    {return Colors.red; }
  }
}
