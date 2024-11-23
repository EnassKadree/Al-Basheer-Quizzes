
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/styles_constants.dart';
import '../../../../Core/functions/functions.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/subject.dart';

class ImportantSubjectCircle extends StatelessWidget {
  const ImportantSubjectCircle({
    super.key,
    required this.subject,
  });

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: InkWell(
        onTap: () {},
        child: Column(
          children: [
            Container(
              height: 68,
              width: 68,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: AppColors.lightYellowColor.withOpacity(.5),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.midNavyColor.withOpacity(.8),
                  width: 1.5,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
              ),
              child: CircleAvatar
              (
                radius: 52,
                backgroundColor: const Color(0xFFdec9a0),
                child: subject.image != null ?
                      Functions().loadImage('${EndPoint.storageUrl}${subject.image}') : 
                      const Icon(Iconsax.book_1, color: Colors.white,),
              ),
            ),
            2.spaceH,
            Text(
              subject.name!,
              style: StylesConsts.dialogContent,
            )
          ],
        ),
      ),
    );
  }
}
