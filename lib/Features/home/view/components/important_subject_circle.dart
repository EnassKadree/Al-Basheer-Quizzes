
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/styles_constants.dart';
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
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      width: 1.5,
                      color: AppColors.midNavyColor)),
              child: CircleAvatar(
                backgroundColor: AppColors.yellowColor.withOpacity(.5),
                radius: 32,
                backgroundImage: subject.image != null ?
                    NetworkImage(subject.image) : null,
                child: subject.image == null ? const Icon(Iconsax.book_1, color: Colors.white,) : null,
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
