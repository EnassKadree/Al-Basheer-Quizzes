
import 'package:albasheer/Core/constants/app_assets.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../app/model/student.dart';

class ProfileImage extends StatelessWidget {
  const ProfileImage({
    super.key,
    required this.student,
  });

  final Student student;

  @override
  Widget build(BuildContext context) {
    return InkWell
    (
      child: CircleAvatar
      (
        radius: 80,
        child: Container
        (
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration
          (
            border: Border.all(width: 1, color: AppColors.greyColor.withOpacity(.3)),
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Image.asset(AppAssets.profile)),
      ),
    );
  }
}