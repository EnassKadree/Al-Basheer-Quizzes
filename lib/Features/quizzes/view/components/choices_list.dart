
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/styles_constants.dart';
import '../../../app/model/questions.dart';
import '../../controller/quiz/quiz_cubit.dart';
import 'choice_button.dart';

class ChoicesList extends StatelessWidget {
  const ChoicesList({
    super.key,
    required this.question,
    required this.cubit,
    required this.quizState,
  });

  final Question question;
  final QuizCubit cubit;
  final QuizState quizState;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: ValueKey(question.content), 
      children: [
        16.spaceH,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('السؤال:',
                style: StylesConsts.midTitleText),
            Text(
              question.content ?? '',
              style: StylesConsts.dialogTitle,
              softWrap: true,
            ),
            16.spaceH,
            const Text('الاختيارات:',
                style: StylesConsts.midTitleText),
            8.spaceH
          ]
        ).mainPadding.staggerListVertical(0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: 
          [
            ...question.choices!.map((choice) {
              return ChoiceButton(
                choice: choice,
                onPressed: () {cubit.selectChoice(choice); },
                isSelected: quizState.selectedChoice?.content == choice.content,
              );
            }),
            Text(quizState.elapsedTime.toString())
          ],
        ).staggerListVertical(1)
      ],
    );
  }
}
