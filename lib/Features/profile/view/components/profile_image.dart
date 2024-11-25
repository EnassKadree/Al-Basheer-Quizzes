
import 'package:albasheer/Core/constants/app_assets.dart';
import 'package:albasheer/Core/constants/shadows_constatns.dart';
import 'package:flutter/material.dart';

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
            color: const Color.fromARGB(255, 255, 254, 245),
            shape: BoxShape.circle,
            boxShadow: ShadowsConsts.sm,
          ),
          child: Image.asset(AppAssets.profile)),
      ),
    );
  }
}