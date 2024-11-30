import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/home/controller/quotes/quotes_cubit.dart';
import 'package:albasheer/Features/home/view/components/animated_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'components/background_container.dart';
import 'components/important_subjects.dart';
import 'components/start_exam_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const BackgroundContainer(),
        Column(
          children: [
            const StartExamContainer(),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                children: [
                  6.spaceH,
                  const Text(
                    'المواد',
                    style: StylesConsts.midTitleText,
                  ).mainPadding.staggerListVertical(3),
                  6.spaceH,
                  const AllSubjects(),
                  Divider(
                    height: 42,
                    thickness: 0.5,
                    color: context.colorScheme.secondary.withOpacity(0.6),
                  ).mainPadding,
                  8.spaceH,
                  BlocConsumer<QuotesCubit, QuotesState>(
                    listener: (context, state)
                    {
                      print('--------------------------------------------------');
                      print(state.toString());
                    },
                    builder: (context, state) 
                    {
                      if(state is QuotesSuccess)
                      {
                        return QuotesSlider(quotes: state.quotes);
                      }
                      return 0.spaceH;
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ],
    );
  }
}
