
import 'package:albasheer/Core/Extensions/string_extensions.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../app/model/choice.dart';

class ChoiceButton extends StatelessWidget {
  const ChoiceButton(
      {super.key, required this.choice, required this.onPressed, this.isSelected = false});
  final Choice choice;
  final void Function()? onPressed;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 32),
      width: double.infinity,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              elevation: 0,
              backgroundColor: isSelected? AppColors.lightNavyColor.withOpacity(.1) : Colors.white,
              foregroundColor: AppColors.midNavyColor,
              side: isSelected? const BorderSide(width: 2, color: AppColors.lightNavyColor) :
              BorderSide(width: 1, color: AppColors.greyColor.withOpacity(.2))),
          onPressed: onPressed,
          child: Center(
            child: choice.content.toLatex
          )),
    );
  }
}
