import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomImageWithBorder extends StatelessWidget {
  const CustomImageWithBorder({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: AppColors.greyColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: context.theme.scaffoldBackgroundColor,
          width: 2.70.w,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
      ),
      child: Image.asset(
        image,
        height: 48.0,
        width: 48.0,
        fit: BoxFit.cover,
      ),
    );
  }
}
