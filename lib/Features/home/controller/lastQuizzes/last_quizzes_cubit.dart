import 'package:albasheer/Features/app/model/last_quiz.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'last_quizzes_state.dart';

class LastQuizzesCubit extends BaseCubit<LastQuizzesState> {
  LastQuizzesCubit() : super(LastQuizzesInitial());
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.lastQuizzes}';

  Future<void> getLastQuizzes() async
  {
    emit(LastQuizzesLoading());

    await executeWithCatch
    (
      action: () async
      {
        User user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
        
        List<LastQuiz> lastQuizzes = parseResponse<LastQuiz>
        (
          response: response,
          fromJson: (data) => LastQuiz.fromJson(data),
        );
        emit(LastQuizzesSuccess(lastQuizzes));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => LastQuizzesFailure(message)
    );
  }
}
