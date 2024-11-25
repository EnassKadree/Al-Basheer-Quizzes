import 'package:albasheer/Features/app/model/questions.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'questions_state.dart';

class QuestionsCubit extends BaseCubit<QuestionsState> {
  QuestionsCubit() : super(QuestionsInitial());
  
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.questions}';

  Future<void> getQuestions(int quizId) async
  {
    emit(QuestionsLoading());

    await executeWithCatch
    (
      action: () async
      {
        User? user = await requireUser();

        Map<String,dynamic> response = await Api().get(url: '$endPoint?quiz_id=$quizId',token: user.token);
        
        List<Question> questions = parseResponse<Question>
        (
          response: response,
          fromJson: (data) => Question.fromJson(data),
        );
        emit(QuestionsSuccess(questions));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => QuestionsFailure(message)
    );
  }
}
