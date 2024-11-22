import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/app/model/unit.dart';
import 'package:albasheer/Features/popup/controller/units/units_cubit.dart';
import 'package:albasheer/Features/popup/view/components/popup/custom_list_view.dart';
import 'package:albasheer/Features/popup/view/components/popup/unit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../Core/components/something_went_wrong.dart';
import '../../../../../Core/lists/lists.dart';
import '../../../controller/chooseQuiz/choose_quiz_cubit.dart';


class SecondStepPopUp extends StatelessWidget {
  const SecondStepPopUp({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final chooseQuizCubit = context.read<ChooseQuizCubit>();
    context.read<UnitsCubit>().getUnits(chooseQuizCubit.state.selectedSubject!.id!);
    return BlocBuilder<UnitsCubit, UnitsState>(
      builder: (context, state) 
      {
        if(state is! UnitsFailure)
        {
          List<Unit> units = state is UnitsSuccess? state.units : Lists().dummyUnits();
          return Skeletonizer
          (
            enabled: state is UnitsLoading,
            child: CustomAnimationListView
            (
              scrollController: ScrollController(),
              isScrollable: true,
              paddingVertical: 8,
              separatedSize: 8,
              itemCount: units.length,
              itemBuilder: (context, index) {
                return UnitButton(unit: units[index]).staggerListVertical(index);
              },
            ),
          ).mainPadding;
        }
        return SomeThingWentWrongWidget(onPressed: (){context.read<UnitsCubit>().getUnits(chooseQuizCubit.state.selectedSubject!.id!);});
      },
    );
  }
}
