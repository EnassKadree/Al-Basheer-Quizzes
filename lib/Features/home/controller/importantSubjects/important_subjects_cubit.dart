import 'package:albasheer/Features/app/model/subject.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/user.dart';

part 'important_subjects_state.dart';

class ImportantSubjectsCubit extends BaseCubit<ImportantSubjectsState> 
{
  ImportantSubjectsCubit() : super(ImportantSubjectsInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.importantSubjects}';

  Future<void> getSubjects() async
  {
    try
    {
      emit(ImportantSubjectsLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(ImportantSubjectsFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
      if (response['data'] is List) 
      {
        List<Subject> subjects = (response['data'] as List)
            .map((data) => Subject.fromJson(data))
            .toList();
        emit(ImportantSubjectsSuccess(subjects));
      }
    }
    catch(e)
    {
      print(e.toString());
      emit(ImportantSubjectsFailure(e.toString().substring(10)));
    }
  }
}
