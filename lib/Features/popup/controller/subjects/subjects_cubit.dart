import 'dart:io';

import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/subject.dart';
import '../../../app/model/user.dart';

part 'subjects_state.dart';

class SubjectsCubit extends BaseCubit<SubjectsState> {
  SubjectsCubit() : super(SubjectsInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.subjects}';

  Future<void> getSubjects() async
  {
    try
    {
      emit(SubjectsLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(SubjectsFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
      if (response['data'] is List) 
      {
        List<Subject> subjects = (response['data'] as List)
            .map((data) => Subject.fromJson(data))
            .toList();
        emit(SubjectsSuccess(subjects));
      }
    }
    on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(SubjectsFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(SubjectsFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch(e)
      {
        emit(SubjectsFailure(e.toString().substring(10)));
      } 
  }
}
