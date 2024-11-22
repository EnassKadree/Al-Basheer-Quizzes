import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/home/view/components/last_quizzes_list.dart';
import 'package:flutter/material.dart';

import 'components/background_container.dart';
import 'components/important_subjects.dart';
import 'components/start_exam_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack
    (
      children: 
      [
        const BackgroundContainer(),
        Column
        (
          children: 
          [
            const StartExamContainer(),
            Expanded(
              child: ListView
              (
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                children: 
                [
                  6.spaceH,
                  const Text('المواد الهامة', style: StylesConsts.midTitleText,).mainPadding.staggerListVertical(3),
                  6.spaceH,
                  const ImportantSubjects(),
                  8.spaceH,
                  const Text('الاختبارات الأخيرة', style: StylesConsts.midTitleText).mainPadding.staggerListVertical(4),
                  8.spaceH,
                  const LastQuizzesList().mainPadding
                ],
              ),
            )
          ],
        ),
      ],
    );
  }
}
