import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/app/model/subject.dart';
import 'package:albasheer/Features/popup/controller/chooseQuiz/choose_quiz_cubit.dart';
import 'package:albasheer/Features/popup/controller/subjects/subjects_cubit.dart';
import 'package:albasheer/Features/popup/view/components/popup/subject_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../Core/components/something_went_wrong.dart';
import '../../../../../Core/lists/lists.dart';
import '../../../controller/popup/pop_up_stepper_cubit.dart';
import '../popup/custom_grid_view.dart';


class FirstStepPopUp extends StatelessWidget {
  const FirstStepPopUp({super.key, this.subject});
  final Subject? subject;

  @override
  Widget build(BuildContext context) 
  {
    final chooseQuizCubit = context.read<ChooseQuizCubit>();
    if(subject != null)
    {
      chooseQuizCubit.updateSubject(subject);
      context.read<PopUpStepperCubit>().increaseIndex();
    }
    context.read<SubjectsCubit>().getSubjects();
    return BlocBuilder<SubjectsCubit, SubjectsState>(
      builder: (context, state) 
      {
        if(state is! SubjectsFailure)
        {
          List<Subject> subjects = state is SubjectsSuccess? state.subjects : Lists().dummySubjects();
          return Skeletonizer
          (
            enabled: state is SubjectsLoading,
            child: CustomAnimationGridView
            (
              controller: ScrollController(),
              maxCrossAxisExtent: 1.sw / 2,
              mainAxisExtent: 700 / 8,
              physics: const BouncingScrollPhysics(),
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                return SubjectButton(subject: subjects[index]).staggerListVertical(index);
              },
            ),
          );
        }
        return SomeThingWentWrongWidget(onPressed: (){context.read<SubjectsCubit>().getSubjects();});
      },
    );
  }
}
