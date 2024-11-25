
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';

import '../../../../Core/components/subject_image.dart';
import '../../../../Core/constants/styles_constants.dart';
import '../../../../Core/functions/functions.dart';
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
        onTap: () 
        {
          Functions().showChooseQuizDialog(context: context, subject: subject);
        },
        child: Column(
          children: [
            SubjectImage(subject: subject),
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
