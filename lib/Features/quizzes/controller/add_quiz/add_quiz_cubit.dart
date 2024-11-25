import 'package:albasheer/Core/base/base_cubit.dart';
import 'package:meta/meta.dart';

import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'add_quiz_state.dart';

class AddQuizCubit extends BaseCubit<AddQuizState> 
{
  AddQuizCubit() : super(AddQuizInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.addQuiz}';

  Future<void> addQuiz({required int mark, required int time, required int quizId}) async
  {
    emit(AddQuizLoading());

    await executeWithCatch
    (
      action: () async
      {
        User? user = await requireUser();

        Map<String,dynamic> body = 
        {
          'mark' : mark.toString(),
          'quiz_id' : quizId.toString(),
          'time' : time.toString()
        };

        Map<String,dynamic> response = await Api().post(url: '$endPoint?quiz_id=$quizId',token: user.token, body: body);
        emit(AddQuizSuccess(response));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => AddQuizFailure(message)
    );
  }
}
