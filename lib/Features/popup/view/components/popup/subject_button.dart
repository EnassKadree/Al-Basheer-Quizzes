
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/app/model/subject.dart';
import 'package:albasheer/Features/popup/controller/chooseQuiz/choose_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../Core/constants/app_colors.dart';
import '../../../controller/popup/pop_up_stepper_cubit.dart';

class SubjectButton extends StatelessWidget {
  const SubjectButton({
    super.key, required this.subject,
  });
  final Subject subject;

  @override
  Widget build(BuildContext context) 
  {
    return InkWell
    (
      onTap: () 
      {
        final bookingCubit = context.read<ChooseQuizCubit>();
        bookingCubit.updateSubject(subject);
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
        child: Center(
          child: Row(
            children: [
              CircleAvatar
              (
                backgroundColor: AppColors.yellowColor.withOpacity(.5),
                backgroundImage: subject.image!= null ? NetworkImage(subject.image) : null,
                child: subject.image == null ? const Icon(Iconsax.book_1) : null
              ),
              10.spaceW,
              Expanded(
                child: Text(
                  subject.name ?? '',
                  style: StylesConsts.listTileTitle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
