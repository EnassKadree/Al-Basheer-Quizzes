import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/components/something_went_wrong.dart';
import 'package:albasheer/Features/app/model/subject.dart';
import 'package:albasheer/Features/popup/controller/subjects/subjects_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/functions/functions.dart';
import '../../../../Core/lists/lists.dart';
import 'important_subject_circle.dart';

class AllSubjects extends StatelessWidget {
  const AllSubjects({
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
            child: BlocConsumer<SubjectsCubit, SubjectsState>(
              listener: (context, state)
              {
                if(state is SubjectsFailure)
                {
                  Functions().showAlertDialog(context, false, state.message);
                }
              },
              builder: (context, state) 
              {
                if(state is! SubjectsFailure)
                {
                  List<Subject> subjects = state is SubjectsSuccess ? state.subjects : Lists().dummySubjects();
                  if(subjects.isEmpty) {return const Center(child: Text('لا يوجد مواد بعد!'));}
                  return Skeletonizer
                  (
                    enabled: state is SubjectsLoading,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: subjects.length,
                      itemBuilder: (context, index) {
                        return SubjectCircle(subject: subjects[index])
                            .staggerListVertical(index);
                      }),
                  );
                }
                return SomeThingWentWrongWidget
                (
                  onPressed: (){context.read<SubjectsCubit>().getSubjects();}
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
