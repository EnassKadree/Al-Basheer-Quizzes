import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../Core/components/custom_button.dart';
import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/styles_constants.dart';
import '../../controller/add_quiz/add_quiz_cubit.dart';
import '../../controller/quiz/quiz_cubit.dart';

class ResultModalSheet extends StatelessWidget {
  const ResultModalSheet({
    super.key,
    required this.cubit,
    required this.status, 
    required this.correctAnswer,
  });

  final QuizCubit cubit;
  final bool status;
  final String correctAnswer;

  @override
  Widget build(BuildContext context) {
    String title = status ? 'إجابة صحيحة!' : 'إجابة خاطئة!';
    String content = status
        ? 'أحسنت! لقد حصلت على علامة إضافية 🤩'
        : 'مع الأسف! اختيار خاطئ 😥';
    Color color = status ? AppColors.lightNavyColor : AppColors.errorColor;
    IconData icon = status ? Iconsax.tick_circle : Iconsax.info_circle;
    TextStyle titleStyle =
        status ? StylesConsts.trueResultTitle : StylesConsts.falseResultTitle;

    return PopScope(
      canPop: false,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 42),
                8.spaceW,
                Text(title, style: titleStyle)
              ],
            ),
            16.spaceH,
            Text(content, style: StylesConsts.listTileTitle),
            status ? 0.spaceH : 
            Column
            (
              crossAxisAlignment: CrossAxisAlignment.start,
              children: 
              [
                8.spaceH,
                const Text('الإجابة الصحيحة هي:  ', style: StylesConsts.listTileTitle, softWrap: true,),
                Align
                (
                  alignment: Alignment.centerLeft,
                  child: Text(correctAnswer, style: StylesConsts.midTitleText, softWrap: true, maxLines: 5,)),
              ],
            ),
            16.spaceH, 
            BlocBuilder<AddQuizCubit, AddQuizState>(
              builder: (context, state) {
                return CustomButton(
              color: status ? null : AppColors.errorColor,
              title: 'التالي',
              onPressed: () 
              {
                cubit.submitSelectedChoice(context);
                context.pop();
              },
            );})
          ],
        ),
      ),
    );
  }
}
