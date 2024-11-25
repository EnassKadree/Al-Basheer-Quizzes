import 'dart:io';

import 'package:albasheer/Features/app/model/questions.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/user.dart';

part 'questions_state.dart';

class QuestionsCubit extends BaseCubit<QuestionsState> {
  QuestionsCubit() : super(QuestionsInitial());
  
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.questions}';

  Future<void> getQuestions(int quizId) async
  {
    try
    {
      emit(QuestionsLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(QuestionsFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: '$endPoint?quiz_id=$quizId',token: user.token);
      if (response['data'] is List) 
      {
        List<Question> questions = (response['data'] as List)
            .map((data) => Question.fromJson(data))
            .toList();
        emit(QuestionsSuccess(questions));
      }
    }
    on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(QuestionsFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(QuestionsFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch(e)
    {
      emit(QuestionsFailure(e.toString().substring(10)));
    } 
  }
}
