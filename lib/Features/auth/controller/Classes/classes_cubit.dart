import 'dart:io';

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
    try
    {
      emit(ClassesLoading());

      Map<String,dynamic> response = await Api().getWithoutToken(url: endPoint);
      if (response['data'] is List) 
      {
        List<SchoolClass> classes = (response['data'] as List)
            .map((data) => SchoolClass.fromJson(data))
            .toList();
        emit(ClassesSuccess(classes));
      }
    }
    on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(ClassesFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(ClassesFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch(e)
      {
        emit(ClassesFailure(e.toString().substring(10)));
      }
  }
}
