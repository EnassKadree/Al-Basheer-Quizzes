import 'dart:io';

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
    try 
    {
      emit(RegisterLoading()); 

      Map<String, dynamic> body;
      
        body = 
        {
          'name' : name,
          'username' : username,
          'phone' : phone,
          'password' : password,
          'school_class_id' : classId.toString()
        };

      Map<String,dynamic> response = await Api().postWithoutTokenWithBody(url: endPoint, body: body);

      emit(RegisterSuccess(response));
    } on SocketException catch (e) 
    {
      if (e.osError != null && e.osError!.message.contains('Failed host lookup')) {
        emit(RegisterFailure('لا يوجد اتصال بالإنترنت'));
      } else {
        emit(RegisterFailure('خطأ في الاتصال بالشبكة'));
      }
    } catch (e) 
      {
        emit(RegisterFailure(e.toString().substring(10)));
      }
  }
}
