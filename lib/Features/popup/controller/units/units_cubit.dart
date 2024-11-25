import 'dart:io';

import 'package:albasheer/Features/app/model/unit.dart';
import 'package:meta/meta.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/data source/user_data_source.dart';
import '../../../app/model/user.dart';

part 'units_state.dart';

class UnitsCubit extends BaseCubit<UnitsState> {
  UnitsCubit() : super(UnitsInitial());

    final String endPoint = '${EndPoint.baseUrl}${EndPoint.units}';

  Future<void> getUnits(int subjectId) async
  {
    try
    {
      emit(UnitsLoading());

      User? user = UserDataSource().getUser();
      if(user == null)
      {emit(UnitsFailure('يرجى تسجيل الدخول أولاً')); return; }

      Map<String,dynamic> response = await Api().get(url: '$endPoint?subject_id=$subjectId',token: user.token);
      if (response['data'] is List) 
      {
        List<Unit> units = (response['data'] as List)
            .map((data) => Unit.fromJson(data))
            .toList();
        emit(UnitsSuccess(units));
      }
    }
    on SocketException catch (e) {
    if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
      emit(UnitsFailure('لا يوجد اتصال بالإنترنت'));
    } else {
      emit(UnitsFailure('خطأ في الاتصال بالشبكة'));
    }
  } catch(e)
    {
      emit(UnitsFailure(e.toString().substring(10)));
    }
  }
}
