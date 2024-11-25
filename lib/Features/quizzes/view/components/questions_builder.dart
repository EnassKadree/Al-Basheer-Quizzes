
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/model/questions.dart';
import '../../controller/quiz/quiz_cubit.dart';
import 'question_animated_switcher.dart';

class QuestionsBuilder extends StatelessWidget {
  const QuestionsBuilder({
    super.key,
    required this.questions,
  });

  final List<Question> questions;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, quizState) {
          final question = questions[quizState.currentQuestionIndex];
          return QuestionAnimatedSwitcher(
            questions: questions,
            question: question,
            quizState: quizState,
          );
        },
      ),
    );
  }
}
