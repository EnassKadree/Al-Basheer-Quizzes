import 'package:albasheer/Features/app/model/subject.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'important_subjects_state.dart';

class ImportantSubjectsCubit extends BaseCubit<ImportantSubjectsState> 
{
  ImportantSubjectsCubit() : super(ImportantSubjectsInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.importantSubjects}';

  Future<void> getSubjects() async
  {
    emit(ImportantSubjectsLoading());

    await executeWithCatch
    (
      action: () async 
      {
        User user = await requireUser();
        Map<String, dynamic> response = await Api().get(url: endPoint, token: user.token);

        List<Subject> subjects = parseResponse<Subject>
        (
          response: response,
          fromJson: (data) => Subject.fromJson(data),
        );
        emit(ImportantSubjectsSuccess(subjects));
      },
      emit: emit,
      failureStateBuilder: (message) => ImportantSubjectsFailure(message),
    );
  }
}
