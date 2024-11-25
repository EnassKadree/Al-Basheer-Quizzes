
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Core/constants/styles_constants.dart';
import '../../controller/quiz/quiz_cubit.dart';

class TimerBuilder extends StatelessWidget {
  const TimerBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final minutes =
            (state.elapsedTime.inSeconds ~/ 60).toString().padLeft(2, '0');
        final seconds =
            (state.elapsedTime.inSeconds % 60).toString().padLeft(2, '0');
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('$minutes:$seconds',style: StylesConsts.stopWatchText,),
        );
      },
    );
  }
}