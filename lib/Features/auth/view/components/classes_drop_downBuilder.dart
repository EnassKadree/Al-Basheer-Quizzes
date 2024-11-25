
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../Core/components/something_went_wrong.dart';
import '../../../../Core/functions/functions.dart';
import '../../../../Core/lists/lists.dart';
import '../../../app/model/class.dart';
import '../../controller/classes/classes_cubit.dart';
import 'classes_drop_down_field.dart';

class ClassesDropDownBuilder extends StatelessWidget {
  const ClassesDropDownBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ClassesCubit, ClassesState>(
      listener: (context, state)
      {
        if(state is ClassesFailure)
        {Functions().showAlertDialog(context, false, state.message);}
      },
      builder: (context, state) 
      {
        if(state is ClassesFailure)
        {
          return SomeThingWentWrongWidget(onPressed: () => context.read<ClassesCubit>().getClasses());
        }
        List<SchoolClass> classes = state is ClassesSuccess? state.classes : Lists().dummyClasses();
        return Skeletonizer
        (
          enabled: state is! ClassesSuccess,
          child: SizedBox
          (
            width: double.infinity,
            child: ClassesDropDownField
            (
              items: classes, text: 'الصف'
            ),
          ),
        );
      },
    );
  }
}
