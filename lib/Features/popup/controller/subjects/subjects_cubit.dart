import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/subject.dart';
import '../../../app/model/user.dart';

part 'subjects_state.dart';

class SubjectsCubit extends BaseCubit<SubjectsState> {
  SubjectsCubit() : super(SubjectsInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.subjects}';

  Future<void> getSubjects() async
  {
    emit(SubjectsLoading());

    await executeWithCatch
    (
      action: () async 
      {
        User? user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
        
        List<Subject> subjects = parseResponse<Subject>
        (
          response: response,
          fromJson: (data) => Subject.fromJson(data),
        );
        emit(SubjectsSuccess(subjects));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => SubjectsFailure(message)
    );
  }
}
