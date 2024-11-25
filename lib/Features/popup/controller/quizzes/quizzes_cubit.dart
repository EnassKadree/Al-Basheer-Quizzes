import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/quiz.dart';
import '../../../app/model/user.dart';

part 'quizzes_state.dart';

class QuizzesCubit extends BaseCubit<QuizzesState> {
  QuizzesCubit() : super(QuizzesInitial());
  
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.unitQuizzes}';

  Future<void> getQuizzes(int unitId) async
  {
    emit(QuizzesLoading());

    await executeWithCatch
    (
      action: () async
      {
        User user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: '$endPoint?unit_id=$unitId',token: user.token);

        List<Quiz> quizzes = parseResponse<Quiz>
        (
          response: response,
          fromJson: (data) => Quiz.fromJson(data),
        );
        emit(QuizzesSuccess(quizzes));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => QuizzesFailure(message)
    );
  }
}
