
import 'package:albasheer/Core/network/end_point.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../app/model/class.dart';

part 'classes_state.dart';

class ClassesCubit extends BaseCubit<ClassesState> 
{
  ClassesCubit() : super(ClassesInitial());
  final String endPoint = '${EndPoint.baseUrl}${EndPoint.classes}';

  Future<void> getClasses() async
  {
    emit(ClassesLoading());

    await executeWithCatch
    (
      action: () async
      {
        Map<String,dynamic> response = await Api().getWithoutToken(url: endPoint);

        List<SchoolClass> classes = parseResponse<SchoolClass>
        (
          response: response,
          fromJson: (data) => SchoolClass.fromJson(data),
        );
        emit(ClassesSuccess(classes));
      }, 
      emit: emit,
      failureStateBuilder: (message) => ClassesFailure(message),
    );
  }
}
