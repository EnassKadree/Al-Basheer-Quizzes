import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/components/something_went_wrong.dart';
import 'package:albasheer/Features/app/model/subject.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/functions/functions.dart';
import '../../../../Core/lists/lists.dart';
import '../../controller/importantSubjects/important_subjects_cubit.dart';
import 'important_subject_circle.dart';

class ImportantSubjects extends StatelessWidget {
  const ImportantSubjects({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Row(
        children: [
          8.spaceW,
          Expanded(
            child: BlocConsumer<ImportantSubjectsCubit, ImportantSubjectsState>(
              listener: (context, state)
              {
                if(state is ImportantSubjectsFailure)
                {
                  Functions().showAlertDialog(context, false, state.message);
                }
              },
              builder: (context, state) 
              {
                if(state is! ImportantSubjectsFailure)
                {
                  List<Subject> subjects = state is ImportantSubjectsSuccess ? state.subjects : Lists().dummyImportantSubjects();
                  if(subjects.isEmpty) {return const Center(child: Text('لا يوجد مواد هامة'));}
                  return Skeletonizer
                  (
                    enabled: state is ImportantSubjectsLoading,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: subjects.length,
                      itemBuilder: (context, index) {
                        return ImportantSubjectCircle(subject: subjects[index])
                            .staggerListVertical(index);
                      }),
                  );
                }
                return SomeThingWentWrongWidget
                (
                  onPressed: (){context.read<ImportantSubjectsCubit>().getSubjects();}
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
