
import 'package:flutter/material.dart';

import '../../../../Core/lists/lists.dart';
import 'last_exams_list_view.dart';

class LastExamsList extends StatelessWidget {
  const LastExamsList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // return 
    // BlocBuilder<ConsultantsCubit, ConsultantsState>(
    //   builder: (context, state) 
    //   {
    //     if(state is ConsultantsSuccess && state.consultants.isNotEmpty)
    //     {
          // int count = getCount(state);
          return LastExamsListView(count: 3, exams: Lists().dummyExams());
    //     }
    //     if(state is ConsultantsSuccess)
    //     {
    //       return const NoConsultantsText();
    //     }
    //     else if(state is ConsultantsLoading)
    //     {
    //       return Skeletonizer(enabled: true, child: TopConsultantsListView(count: 3, consultants: Lists().dummyConsultants()));
    //     }
    //     return SomeThingWentWrongWidget(onPressed: () {context.read<ConsultantsCubit>().getConsultants();},);
    //   }
    // );
  }

  // int getCount(ConsultantsSuccess state) 
  // {
  //   final int totalCount = state.consultants.length;
  //   final int count;
  //   if(totalCount >= 3)
  //   {count = 3;}
  //   else {count = totalCount;}
  //   return count;
  // }
}
