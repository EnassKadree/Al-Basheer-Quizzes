import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:flutter/material.dart';
import '../../../../Core/base/base_cubit.dart';

import 'pop_up_stepper_state.dart';


class PopUpStepperCubit extends BaseCubit<PopUpStepperState> 
{
  PageController titleController = PageController();
  PageController pageController = PageController();
  PopUpStepperCubit() : super(PopUpStepperState.init());

  inialState(int max) => emit(state.copyWith(maxCount: max));

  increaseIndex() 
  {
    if (state.index + 1 >= state.maxCount) return;
    emit(state.copyWith(index: state.index + 1));
    titleController.animateToPage(
      state.index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.ease,
    );
    pageController.animateToPage(
      state.index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.ease,
    );
  }

  decreaseIndex(BuildContext context) 
  {
    if (state.index - 1 < 0) {
      context.pop();
    } else {
      emit(state.copyWith(index: state.index - 1));
      titleController.animateToPage(
        state.index,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
      pageController.animateToPage(
        state.index,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    }
  }
}
