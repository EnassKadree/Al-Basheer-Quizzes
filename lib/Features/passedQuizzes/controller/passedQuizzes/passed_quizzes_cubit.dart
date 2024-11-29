import 'package:albasheer/Features/app/model/passed_quiz.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'passed_quizzes_state.dart';

class PassedQuizzesCubit extends BaseCubit<PassedQuizzesState> 
{
  PassedQuizzesCubit() : super(PassedQuizzesInitial());

    final String endPoint = '${EndPoint.baseUrl}${EndPoint.completedQuizzes}';

  Future<void> getQuizzes() async
  {
    emit(PassedQuizzesLoading());

    await executeWithCatch
    (
      action: () async
      {
        User user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);

        List<PassedQuiz> quizzes = parseResponse<PassedQuiz>
        (
          response: response,
          fromJson: (data) => PassedQuiz.fromJson(data),
        );
        emit(PassedQuizzesSuccess(quizzes));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => PassedQuizzesFailure(message)
    );
  }
}
