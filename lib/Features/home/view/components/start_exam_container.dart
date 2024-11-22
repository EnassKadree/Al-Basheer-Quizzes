import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/app_assets.dart';
import 'package:albasheer/Core/constants/app_colors.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Core/functions/functions.dart';
import 'package:flutter/material.dart';

import 'custom_image_with_border.dart';


class StartExamContainer extends StatelessWidget 
{
  const StartExamContainer({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return Container
    (
      padding: const EdgeInsets.only(top: 64, bottom: 32),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      child: Column
      (
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'اختبر نفسك بنفسك!',
            style: StylesConsts.lightMidTitleText
          ).staggerListVertical(0),
          7.spaceH,
          const Text(
            'اختر اختباراً لأي مادة وفي أي وقت',
            style: StylesConsts.lightDisplayTextSm
          ).staggerListVertical(1),
          Divider(
            height: 42,
            thickness: 0.5,
            color: context.colorScheme.secondaryContainer.withOpacity(0.6),
          ).staggerListVertical(2),
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => Align(
                        widthFactor: 0.7,
                        child: CustomImageWithBorder(image: '${AppAssets.subjectsBase}${index+5}.${AppAssets.imageExtension}',).staggerListVertical(index),
                      ),
                    ),
                  ),
                  30.spaceW,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    textDirection: TextDirection.ltr,
                    children: List.generate(
                      3,
                      (index) => Align(
                        widthFactor: 0.7,
                        child: CustomImageWithBorder(image: '${AppAssets.subjectsBase}${index+1}.${AppAssets.imageExtension}',).staggerListVertical(index),
                      ),
                    ),
                  ),
                ],
              ),
              const CustomImageWithBorder(image: AppAssets.subject4).staggerListVertical(6)
            ],
          ),
          20.spaceH,
          TextButton
          (
            style: ElevatedButton.styleFrom
            (
              padding: const EdgeInsets.symmetric(horizontal: 32),
              elevation: 0,
              backgroundColor: AppColors.lightYellowColor.withOpacity(.2),
              foregroundColor: AppColors.lightYellowColor,
            ),
            onPressed: ()
            {
              Functions().showChooseQuizDialog(context: context);
            }, 
            child: const Text('ابدأ اختباراً جديداً')
          ).staggerListVertical(3)
        ],
      ),
    );
  }
}
