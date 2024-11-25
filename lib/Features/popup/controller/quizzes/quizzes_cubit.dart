import 'dart:io';

import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/quiz.dart';
import '../../../app/model/user.dart';

part 'quizzes_state.dart';

class QuizzesCubit extends BaseCubit<QuizzesState> {
  QuizzesCubit() : super(QuizzesInitial());
  
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.unitQuizzes}';

  Future<void> getQuizzes(int unitId) async
  {
    try
    {
      emit(QuizzesLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(QuizzesFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: '$endPoint?unit_id=$unitId',token: user.token);
      if (response['data'] is List) 
      {
        List<Quiz> quizzes = (response['data'] as List)
            .map((data) => Quiz.fromJson(data))
            .toList();
        emit(QuizzesSuccess(quizzes));
      }
    }
    on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(QuizzesFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(QuizzesFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch(e)
      {
        emit(QuizzesFailure(e.toString().substring(10)));
      }
  }
}
