
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/styles_constants.dart';

class QuizOrderCircle extends StatelessWidget {
  const QuizOrderCircle({super.key, required this.number});
  final String number;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar
    (
      backgroundColor: AppColors.lightYellowColor.withOpacity(.3),
      child: Text(number, 
      style: StylesConsts.listTileTitle,)
    );
  }
}
