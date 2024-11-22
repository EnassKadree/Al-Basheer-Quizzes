import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/shadows_constatns.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:flutter/material.dart';

import '../../../app/model/exam.dart';

class LastExamContainer extends StatelessWidget {
  const LastExamContainer({super.key, required this.exam, required this.index});
  final Exam exam;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container
    (
      padding: const EdgeInsets.symmetric(horizontal: 4),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        boxShadow: ShadowsConsts.sm,
      ),
      child: ListTile
      (
        onTap: ()
        {
          
        },
        title: Text
        (
          exam.subjectName ?? '',
          style: StylesConsts.listTileTitle,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
        subtitle: Text(
          exam.unitName ?? '',
          style: StylesConsts.listTileContent,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        trailing: Text(exam.createdAt!.substring(0,10), style: StylesConsts.listTileTrailing,),
      ),
    ).staggerListVertical(index);
  }
}
