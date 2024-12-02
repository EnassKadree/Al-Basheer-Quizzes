import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/components/custom_progress_indicator.dart';
import 'package:albasheer/Core/functions/functions.dart';
import 'package:albasheer/Features/quizzes/controller/add_quiz/add_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../home/view/home_layout.dart';
import '../controller/questions/questions_cubit.dart';
import '../controller/quiz/quiz_cubit.dart';
import 'components/choice_submit_button.dart';
import 'components/quiz_page_app_bar.dart';
import 'components/quiz_screen_builder.dart';

class QuizScreen extends StatelessWidget {

  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const QuizPageAppBar(),
      bottomNavigationBar: const ChoiceSubmitButton(),
      body: BlocConsumer<AddQuizCubit, AddQuizState>
      (
        listener: (context, state)
        {
          if(state is AddQuizFailure)
          {
            Functions().showAlertDialog(context, false, state.message);
          }
          if(state is AddQuizSuccess)
          {
            context.pushAndRemoveAll(const HomeLayoutWrapper());
            final cubit = context.read<QuizCubit>();
            int mark = cubit.state.mark;
            int fullMark = cubit.state.totalQuestions;
            Functions().showAlertDialog(context, true, 'لقد حصلت على $mark من $fullMark علامات');
          }
        },
        builder: (context, state) 
        {
          return CustomProgressIndicator
          (
            inAsyncCall: state is AddQuizLoading,
            child: const QuizScreenBuilder(),
          );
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
      child: const QuizScreen(),
    );
  }
}
