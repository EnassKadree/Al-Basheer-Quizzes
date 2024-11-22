
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/home/view/components/last_exam_container.dart';
import 'package:flutter/material.dart';

import '../../../app/model/exam.dart';


class LastExamsListView extends StatelessWidget 
{
  const LastExamsListView({
    super.key,
    required this.count, required this.exams,
  });
  final List<Exam> exams; 
  final int count;

  @override
  Widget build(BuildContext context) {
    if(exams.isNotEmpty)
    {
      return ListView.builder
      (
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: count,
        itemBuilder: (context, index) 
        {
          return LastExamContainer(exam: exams[index], index: index,);
        }
      );
    }
    else {return const Text('لا يوجد امتحانات بعد!', style: StylesConsts.tabText,);}
  }
}
