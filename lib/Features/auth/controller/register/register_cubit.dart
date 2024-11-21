import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> 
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
      print('-----------------------------------------------------');
      print(response);

      emit(RegisterSuccess(response));
    } catch (e) 
    {
      print(e.toString());
      emit(RegisterFailure(e.toString().substring(10)));
    }
  }
}
