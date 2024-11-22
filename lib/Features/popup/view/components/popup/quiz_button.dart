
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/app/model/quiz.dart';
import 'package:albasheer/Features/popup/controller/chooseQuiz/choose_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../Core/constants/app_colors.dart';
import '../../../controller/popup/pop_up_stepper_cubit.dart';

class QuizButton extends StatelessWidget {
  const QuizButton({
    super.key, required this.quiz,
  });
  final Quiz quiz;

  @override
  Widget build(BuildContext context) 
  {
    return InkWell
    (
      onTap: () 
      {
        final bookingCubit = context.read<ChooseQuizCubit>();
        bookingCubit.updateQuiz(quiz);
        context.read<PopUpStepperCubit>().increaseIndex();
      },
      child: Ink(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.greyColor.withOpacity(.1)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: ListTile(
          leading: const Icon(Iconsax.profile, color: AppColors.yellowColor,),
          title: Row(
            children: 
            [
              const Text(
                'الاختبار رقم',
                style: StylesConsts.listTileTitle,
                overflow: TextOverflow.ellipsis,
              ),
              6.spaceW,
              CircleAvatar
              (
                backgroundColor: AppColors.lightYellowColor.withOpacity(.3),
                child: Text(quiz.order.toString(), 
                style: StylesConsts.listTileTitle,)
              ),
            ],
          ),
        ),
      ),
    );
  }
}
