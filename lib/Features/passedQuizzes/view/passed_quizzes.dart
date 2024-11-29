import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:flutter/material.dart';

import '../../home/view/components/background_container.dart';
import '../../home/view/components/custom_home_app_bar.dart';
import 'components/passed_quizzes_list_builder.dart';

class PassedQuizzesPage extends StatelessWidget {
  const PassedQuizzesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackgroundContainer(height: MediaQuery.of(context).size.height / 5),
        Scaffold(
            backgroundColor: Colors.transparent,
            appBar: const CustomHomeAppBar(),
            body: ListView
            (
              padding: EdgeInsets.only(top: MediaQuery.of(context).size.height/15),
              children: 
              [
                const Text('الامتحانات المنتهية', style: StylesConsts.titleText,).staggerListVertical(0),
                12.spaceH,
                const PassedQuizzesListBuilder(),
              ],
            ).mainPadding
          ),
      ],
    );
  }
}
