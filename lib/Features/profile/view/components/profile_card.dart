
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';

class ProfileCard extends StatelessWidget 
{
  const ProfileCard({
    super.key, required this.title, required this.subtitle,
  });
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) 
  {
    return Padding
    (
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Container
      (
        margin: const EdgeInsetsDirectional.symmetric(vertical: 4),
        decoration: BoxDecoration
        (
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: AppColors.greyColor.withOpacity(.3))
        ),
        child: ListTile
        (
          title: Text
          (
            title, 
            style: StylesConsts.userInfoTitle,
          ),
          subtitle: Padding
          (
            padding: const EdgeInsets.only(right: 16),
            child: Text(subtitle, style: StylesConsts.userInfoContent)),
        ),
      ),
    );
  }
}
