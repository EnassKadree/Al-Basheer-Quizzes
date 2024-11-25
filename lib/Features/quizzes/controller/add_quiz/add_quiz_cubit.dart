import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/user.dart';

part 'add_quiz_state.dart';

class AddQuizCubit extends Cubit<AddQuizState> 
{
  AddQuizCubit() : super(AddQuizInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.addQuiz}';

  Future<void> addQuiz({required int mark, required int time, required int quizId}) async
  {
    try
    {
      emit(AddQuizLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(AddQuizFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> body = 
      {
        'mark' : mark.toString(),
        'quiz_id' : quizId.toString(),
        'time' : time.toString()
      };

      Map<String,dynamic> response = await Api().post(url: '$endPoint?quiz_id=$quizId',token: user.token, body: body);
      emit(AddQuizSuccess(response));
    }
    on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(AddQuizFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(AddQuizFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch(e)
      {
        emit(AddQuizFailure(e.toString().substring(10)));
      }
  }
}
