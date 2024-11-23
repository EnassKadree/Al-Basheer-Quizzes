import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Core/constants/app_assets.dart';
import '../../controller/quiz/quiz_cubit.dart';

class QuizPageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const QuizPageAppBar({
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar
    (
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: Image.asset(AppAssets.logo2String, width: 100,).staggerListVertical(0),
      
      bottom: PreferredSize
      (
        preferredSize: const Size.fromHeight(4.0),
        child: Stack
        (
          children: 
          [
            Container
            (
              height: 4.0,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration
              (
                color: Theme.of(context)
                    .colorScheme
                    .secondary
                    .withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            BlocBuilder<QuizCubit, QuizState>
            (
              buildWhen: (previous, current) 
              {
                return (previous.currentQuestionIndex != current.currentQuestionIndex || current.currentQuestionIndex == 0);
              },
              builder: (context, state) 
              {
                double size;
                if (state.totalQuestions == 0) {
                  size = 0;
                } else {
                  size = (state.currentQuestionIndex + 1) / state.totalQuestions;
                }
                return AnimatedContainer
                (
                  duration: const Duration(milliseconds: 500),
                  height: 4.0,
                  alignment: Alignment.centerLeft,
                  width: MediaQuery.of(context).size.width * size,
                  decoration: BoxDecoration
                  (
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              },
            ),
          ]
            .animate(
              interval: const Duration(milliseconds: 500),
              delay: const Duration(milliseconds: 500),
            )
            .slideX(
              begin: -1,
              end: 0,
              duration: const Duration(milliseconds: 500),
            )
            .fade(),
        ),
      ),
    );
  }
}
