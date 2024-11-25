import 'package:albasheer/Features/app/model/unit.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/user.dart';

part 'units_state.dart';

class UnitsCubit extends BaseCubit<UnitsState> {
  UnitsCubit() : super(UnitsInitial());

    final String endPoint = '${EndPoint.baseUrl}${EndPoint.units}';

  Future<void> getUnits(int subjectId) async
  {
    emit(UnitsLoading());

    await executeWithCatch
    (
      action: () async
      {
        User? user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: '$endPoint?subject_id=$subjectId',token: user.token);

        List<Unit> units = parseResponse<Unit>
        (
          response: response,
          fromJson: (data) => Unit.fromJson(data),
        );
        emit(UnitsSuccess(units));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => UnitsFailure(message)
    );
  }
}
