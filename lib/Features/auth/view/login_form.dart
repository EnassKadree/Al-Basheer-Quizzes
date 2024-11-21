import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/components/custom_progress_indicator.dart';
import 'package:albasheer/Features/auth/view/components/custom_text_form_field.dart';
import 'package:albasheer/Features/home/view/home_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/components/custom_button.dart';
import '../../../Core/constants/styles_constants.dart';
import '../../../Core/functions/functions.dart';
import '../controller/login/login_cubit.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<LoginCubit>(context);
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) 
      {
        if (state is LoginSuccess) 
        {
          context.pushAndRemoveAll(const HomeLayoutWrapper());
        }
        if (state is LoginFailure) 
        {
          Functions().showAlertDialog(context, false, state.message);
        }
      },
      builder: (context, state) 
      {
        return CustomProgressIndicator
        (
          inAsyncCall: state is LoginLoading,
          child: Scaffold(
            bottomNavigationBar: CustomButton(title: 'تسجيل الدخول', onPressed: (){login(cubit);}),
            body: Form(
              key: cubit.formKey,
              child: SingleChildScrollView
              (
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('أهلاً مجدداً!', style: StylesConsts.titleText),
                    16.spaceH,
                    CustomTextFromField(
                        label: 'اسم المستخدم',
                        controller: cubit.usernameCon,
                        type: TextInputType.name),
                    12.spaceH,
                    CustomTextFromField(
                        label: 'كلمة السر',
                        controller: cubit.passwordCon,
                        type: TextInputType.visiblePassword),
                    12.spaceH
                  ],
                ).staggerListVertical(0),
              ),
            ),
          ),
        );
      },
    );
  }

  login(LoginCubit cubit) async
  {
    if(cubit.formKey.currentState!.validate())
    {
      await cubit.login
      (
        username: cubit.usernameCon.text, 
        password: cubit.passwordCon.text
      );
    }
  }
}
