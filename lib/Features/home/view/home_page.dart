import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/home/view/components/last_exams_list.dart';
import 'package:flutter/material.dart';

import '../../../Core/clipper/custom_clipper2.dart';
import '../../../Core/constants/app_colors.dart';
import '../../../Core/constants/shadows_constatns.dart';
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
        ClipPath
        (
          clipper: CustomCurveClipper2(),
          child: Container
          (
            padding: EdgeInsets.zero,
            height: MediaQuery.of(context).size.height/2,
            decoration: BoxDecoration
            (
              boxShadow: ShadowsConsts.sm,
              gradient: const LinearGradient
              (
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: AppColors.gradientColors
              )
            ),
          ),
        ),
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
                  const Text('المواد الهامة', style: StylesConsts.midTitleText,).mainPadding.staggerListVertical(3),
                  6.spaceH,
                  const ImportantSubjects(),
                  8.spaceH,
                  const Text('الاختبارات الأخيرة', style: StylesConsts.midTitleText).mainPadding.staggerListVertical(4),
                  8.spaceH,
                  const LastExamsList().mainPadding
                ],
              ),
            )
          ],
        ),
      ],
    );
  }
}