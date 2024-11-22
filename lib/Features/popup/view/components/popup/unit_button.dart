
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/app/model/unit.dart';
import 'package:albasheer/Features/popup/controller/chooseQuiz/choose_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/constants/app_colors.dart';
import '../../../controller/popup/pop_up_stepper_cubit.dart';

class UnitButton extends StatelessWidget {
  const UnitButton({
    super.key, required this.unit,
  });
  final Unit unit;

  @override
  Widget build(BuildContext context) 
  {
    return InkWell
    (
      onTap: () 
      {
        final bookingCubit = context.read<ChooseQuizCubit>();
        bookingCubit.updateUnit(unit);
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
          leading: CircleAvatar
          (
            backgroundColor: AppColors.lightYellowColor.withOpacity(.3),
            child: Text(unit.order.toString(), 
            style: StylesConsts.listTileTitle,)
          ),
          title: Text(
            unit.name ?? '',
            style: StylesConsts.listTileTitle,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
