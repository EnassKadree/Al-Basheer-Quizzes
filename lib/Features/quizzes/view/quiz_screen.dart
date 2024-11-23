import 'package:albasheer/Core/components/something_went_wrong.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../Core/lists/lists.dart';
import '../../app/model/questions.dart';
import '../controller/questions/questions_cubit.dart';
import '../controller/quiz/quiz_cubit.dart';
import 'components/choice_submit_button.dart';
import 'components/question_animated_switcher.dart';
import 'components/quiz_page_app_bar.dart';

class QuizScreen extends StatelessWidget {
  final int quizId;

  const QuizScreen({super.key, required this.quizId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const QuizPageAppBar(),
      bottomNavigationBar: const ChoiceSubmitButton(),
      body: BlocConsumer<QuestionsCubit, QuestionsState>(
        listener: (context, questionsState) {
          if (questionsState is QuestionsSuccess) 
          {
            context.read<QuizCubit>().initializeQuestions(questionsState.questions);
          }
        },
        builder: (context, questionsState) 
        {
          if (questionsState is! QuestionsFailure) 
          {
            List<Question> questions = questionsState is QuestionsSuccess
                ? questionsState.questions
                : Lists().dummyQuestions();
            return Skeletonizer
            (
              enabled: questionsState is QuestionsLoading,
              child: BlocBuilder<QuizCubit, QuizState>(
                builder: (context, quizState) 
                {
                  final question = questions[quizState.currentQuestionIndex];
                  return QuestionAnimatedSwitcher(questions: questions, question: question, quizState: quizState,);
                },
              ),
            );
          }
          return Center(child: SomeThingWentWrongWidget(onPressed: () {
            context.read<QuestionsCubit>().getQuestions(quizId);
          }));
        },
      ),
    );
  }
}

class QuizScreenWrapper extends StatelessWidget {
  const QuizScreenWrapper({super.key, required this.quizId});
  final int quizId;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => QuestionsCubit()..getQuestions(quizId)),
          BlocProvider(create: (_) => QuizCubit(quizId: quizId)),
        ],
        child: QuizScreen(
          quizId: quizId,
        ));
  }
}
