import 'package:flutter/material.dart';

import '../../../../Core/base/base_cubit.dart';
import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';

part 'register_state.dart';

class RegisterCubit extends BaseCubit<RegisterState> 
{
  RegisterCubit() : super(RegisterInitial());

    final String endPoint = '${EndPoint.baseUrl}${EndPoint.register}';
    
    final nameCon = TextEditingController();
    final phoneCon = TextEditingController();
    final usernameCon = TextEditingController();
    final passwordCon = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> register({required String name ,required String phone, required String username,required String password, required int  classId}) async 
  {
    emit(RegisterLoading()); 
    await executeWithCatch
    (
      action: () async
      {
        Map<String, dynamic> body =
        {
          'name' : name,
          'username' : username,
          'phone' : phone,
          'password' : password,
          'school_class_id' : classId.toString()
        };

        Map<String,dynamic> response = await Api().postWithoutTokenWithBody(url: endPoint, body: body);
        emit(RegisterSuccess(response));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => RegisterFailure(message)
    );
  }
}
