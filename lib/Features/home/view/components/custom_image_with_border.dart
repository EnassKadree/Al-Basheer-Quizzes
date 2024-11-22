import 'package:albasheer/Core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class CustomImageWithBorder extends StatelessWidget {
  const CustomImageWithBorder({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      width: 48,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: const Color(0xFFdec9a0),
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.midNavyColor.withOpacity(.8),
          width: 2.70.w,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
      ),
      child: CircleAvatar
      (
        radius: 52,
        backgroundColor: const Color(0xFFdec9a0),
        child: Image.asset(image, width: 28,)
      ),
    );
  }
}
