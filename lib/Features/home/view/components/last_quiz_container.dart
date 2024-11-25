import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/components/quiz_order_circle.dart';
import 'package:albasheer/Core/constants/shadows_constatns.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/quizzes/view/quiz_screen.dart';
import 'package:flutter/material.dart';

import '../../../app/model/last_quiz.dart';


class LastQuizContainer extends StatelessWidget {
  const LastQuizContainer({super.key, required this.quiz, required this.index});
  final LastQuiz quiz;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container
    (
      padding: const EdgeInsets.symmetric(horizontal: 4),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        boxShadow: ShadowsConsts.sm,
      ),
      child: ListTile
      (
        onTap: ()
        {
          context.push(QuizScreenWrapper(quizId: quiz.id!));
        },
        leading: QuizOrderCircle(number: quiz.order.toString()),
        title: Text
        (
          quiz.unit?.subject?.name ?? '',
          style: StylesConsts.listTileTitle,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
        subtitle: Text(
          quiz.unit?.name ?? '',
          style: StylesConsts.listTileContent,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        trailing: Text(quiz.createdAt!.substring(0,10), style: StylesConsts.listTileTrailing,),
      ),
    ).staggerListVertical(index);
  }
}
