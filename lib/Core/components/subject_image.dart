import 'package:albasheer/Features/app/model/subject.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../constants/app_colors.dart';
import '../functions/functions.dart';
import '../network/end_point.dart';

class SubjectImage extends StatelessWidget {
  const SubjectImage({
    super.key,
    required this.subject, this.size = 68, this.hasBorder = true
  });

  final Subject subject;
  final double size;
  final bool hasBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: AppColors.lightYellowColor.withOpacity(.5),
        shape: BoxShape.circle,
        border: hasBorder? Border.all(
          color: AppColors.midNavyColor.withOpacity(.8),
          width: 1.5,
          strokeAlign: BorderSide.strokeAlignOutside,
        ) : null,
      ),
      child: CircleAvatar
      (
        radius: size * .86,
        backgroundColor: const Color(0xFFdec9a0),
        child: subject.image != null ?
              Functions().loadImage('${EndPoint.storageUrl}${subject.image}') : 
              const Icon(Iconsax.book_1, color: Colors.white,),
      ),
    );
  }
}
