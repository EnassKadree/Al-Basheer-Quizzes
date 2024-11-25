import 'dart:io';

import 'package:albasheer/Features/app/model/last_quiz.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/user.dart';

part 'last_quizzes_state.dart';

class LastQuizzesCubit extends BaseCubit<LastQuizzesState> {
  LastQuizzesCubit() : super(LastQuizzesInitial());
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.lastQuizzes}';

  Future<void> getLastQuizzes() async
  {
    try
    {
      emit(LastQuizzesLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(LastQuizzesFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
      if (response['data'] is List) 
      {
        List<LastQuiz> lastQuizzes = (response['data'] as List)
            .map((data) => LastQuiz.fromJson(data))
            .toList();
        emit(LastQuizzesSuccess(lastQuizzes));
      }
    }
    on SocketException catch (e) 
    {
    if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
      emit(LastQuizzesFailure('لا يوجد اتصال بالإنترنت'));
    } else {
      emit(LastQuizzesFailure('خطأ في الاتصال بالشبكة'));
    }
    } catch(e)
      {
        emit(LastQuizzesFailure(e.toString().substring(10)));
      }
  }
}
