
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Core/components/custom_button.dart';
import '../../../../Core/functions/functions.dart';
import '../../controller/quiz/quiz_cubit.dart';
import 'result_modal_sheet.dart';

class ChoiceSubmitButton extends StatelessWidget {
  const ChoiceSubmitButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, quizState) 
      {
        final cubit = context.read<QuizCubit>();
        return Padding(
        padding: const EdgeInsets.all(16),
        child: AbsorbPointer
        (
          // absorbing: context.read<AddQuizCubit>().state is AddQuizLoading,
          absorbing: false,
          child: CustomButton(
            title: 'اختيار',
            onPressed: () 
            {
              if (quizState.selectedChoice == null) 
              {
                Functions().showSnackBar(context, 'قم باختيار إجابة أولاً');
                return;
              }
              else 
              {
                showModalBottomSheet
                (
                  isDismissible: false,
                  enableDrag: false,
                  context: context, 
                  builder: (context)
                  {
                    return ResultModalSheet
                    (
                      cubit: cubit, 
                      status: quizState.selectedChoice!.isTrue!,
                      correctAnswer: quizState.questions[quizState.currentQuestionIndex].correctAnswer ?? '',
                    );
                  });
              }
            },
          ),
        ));
      }
    );
  }
}
