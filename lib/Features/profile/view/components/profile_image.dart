
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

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
        backgroundColor: const Color(0xFFdec9a0),
        backgroundImage: student.image != null ? NetworkImage(student.image) : null,
        child: student.image == null ? const Opacity
        (
          opacity: .9,
          child: Icon(Iconsax.profile_circle, size: 150)) : null,
      ),
    );
  }
}