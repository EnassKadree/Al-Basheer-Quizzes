import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/list_string_extensions.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Features/popup/controller/quizzes/quizzes_cubit.dart';
import 'package:albasheer/Features/popup/controller/subjects/subjects_cubit.dart';
import 'package:albasheer/Features/popup/controller/units/units_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Core/constants/styles_constants.dart';
import '../controller/chooseQuiz/choose_quiz_cubit.dart';
import '../controller/popup/pop_up_stepper_cubit.dart';
import '../controller/popup/pop_up_stepper_state.dart';

class CustomStepperScreen extends StatelessWidget {
  final List<String> titles;
  final List<String> titlesButtons;
  final List<Widget> children;
  final void Function() onPressed;

  const CustomStepperScreen({
    super.key,
    required this.titles,
    required this.titlesButtons,
    required this.children,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) 
  {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ChooseQuizCubit(),),
        BlocProvider(create: (context) => PopUpStepperCubit()),
        BlocProvider(create: (context) => SubjectsCubit()..getSubjects()),
        BlocProvider(create: (context) => UnitsCubit()),
        BlocProvider(create: (context) => QuizzesCubit()),
      ],
      child: BlocBuilder<PopUpStepperCubit, PopUpStepperState>(
        buildWhen: (previous, current) 
        {
          return previous.index != current.index;
        },
        builder: (context, state) 
        {
          final popUpStepperCubit = context.read<PopUpStepperCubit>();
          return SizedBox(
            width: 1.sw,
            height: 1.sh,
            child: Column
            (
              children: 
              [
                SizedBox
                (
                  height: 60.h,
                  child: AppBar
                  (
                    leading: IconButton
                    (
                      onPressed: () => state.index > 0
                          ? context.pop()
                          : popUpStepperCubit.decreaseIndex(context),
                      icon: const Icon(Icons.close),
                    ),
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

                          BlocBuilder<PopUpStepperCubit, PopUpStepperState>
                          (
                            buildWhen: (previous, current) 
                            {
                              return previous.index != current.index;
                            },
                            builder: (context, state) 
                            {
                              double size = MediaQuery.of(context).size.width /
                                  state.maxCount;
                              return AnimatedContainer
                              (
                                duration: const Duration(milliseconds: 500),
                                height: 4.0,
                                alignment: Alignment.centerLeft,
                                width: size * (state.index),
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
                  ),
                ),
                Container
                (
                  height: 80.h,
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Stack(
                    children: [
                      BlocBuilder<PopUpStepperCubit, PopUpStepperState>(
                        builder: (context, state) {
                          return state.index == 0
                              ? Container(height: 10)
                              : Positioned(
                                  right: 0,
                                  top: 0,
                                  child: TextButton(
                                    style: TextButton.styleFrom
                                    (
                                      backgroundColor: Colors.white,
                                    ),
                                    onPressed: () 
                                    {
                                      popUpStepperCubit.decreaseIndex(context);
                                    },
                                    child: Text('عودة', style: StylesConsts.listTileContent,),
                                  ),
                                );
                        },
                      ),
                      Column
                      (
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          18.spaceH,
                          const FittedBox(
                            child: Text
                            (
                              'اختيار امتحان',
                              style: StylesConsts.midTitleText
                            ),
                          ),
                          DefaultTextStyle(
                            style: Theme.of(context).textTheme.bodySmall!,
                            child: SizedBox(
                              height: 20,
                              child: BlocBuilder<PopUpStepperCubit,
                                  PopUpStepperState>(
                                buildWhen: (previous, current) {
                                  return previous.index != current.index;
                                },
                                builder: (context, state) {
                                  return PageView.builder(
                                    controller:
                                        popUpStepperCubit.titleController,
                                    itemCount: state.maxCount,
                                    scrollDirection: Axis.vertical,
                                    physics:
                                    const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return FittedBox(
                                        child: titles.toWidget[index],
                                      );
                                    },
                                  );
                                },
                              ),
                            )
                                .animate()
                                .slideY(
                                  begin: 2,
                                  end: 0,
                                  duration: const Duration(milliseconds: 500),
                                )
                                .fade(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: popUpStepperCubit.pageController,
                    itemCount: state.maxCount,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return children[index];
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
