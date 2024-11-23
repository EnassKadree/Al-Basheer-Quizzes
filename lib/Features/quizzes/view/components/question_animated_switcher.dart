
import 'package:albasheer/Features/quizzes/controller/quiz/quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/model/questions.dart';
import 'choices_list.dart';

class QuestionAnimatedSwitcher extends StatelessWidget {
  const QuestionAnimatedSwitcher({
    super.key,
    required this.questions,
    required this.question, required this.quizState,
  });

  final List<Question> questions;
  final Question question;
  final QuizState quizState;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher
    (
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (child, animation) 
      {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero, 
          ).animate(animation),
          child: child,
        );
      },
        child: quizState.currentQuestionIndex < questions.length
        ? ChoicesList(
            key: ValueKey(quizState.currentQuestionIndex),
            question: question,
            cubit: context.read<QuizCubit>(),
            quizState: quizState,
          )
        : const SizedBox(),
      );
  }
}
