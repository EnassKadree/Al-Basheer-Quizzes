import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Features/auth/controller/classes/classes_cubit.dart';
import 'package:albasheer/Features/auth/controller/login/login_cubit.dart';
import 'package:albasheer/Features/auth/controller/register/register_cubit.dart';
import 'package:albasheer/Features/auth/controller/selectedClass/selected_class_cubit.dart';
import 'package:albasheer/Features/auth/view/login_form.dart';
import 'package:albasheer/Features/auth/view/signup_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/constants/styles_constants.dart';
import 'components/auth_page_header.dart';


class AuthHomePage extends StatelessWidget {
  const AuthHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController
    (
      animationDuration: const Duration(milliseconds: 600),
      length: 2,
      child: Scaffold
      (
        body: ListView
        (
          children:  
          [
            AuthPageHeader
            (
              widget: Column
              (
                children: 
                [
                  const TabBar
                  (
                    tabs: 
                    [
                      Text('تسجيل حساب', style: StylesConsts.tabText,),
                      Text('تسجيل الدخول', style: StylesConsts.tabText,),
                    ]
                  ),
                  16.spaceH,
                  SizedBox
                  (
                    height: MediaQuery.of(context).size.height/1.7,
                    child: const TabBarView
                    (
                      children: 
                      [
                        SignUpForm(),
                        LoginForm()
                      ]
                    ),
                  )
                ],
              )
            ),
          ],
        ),
      ),
    );
  }
}

class AuthHomePageWrapper extends StatelessWidget {
  const AuthHomePageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider
    (
      providers: 
      [
        BlocProvider(create: (context) => RegisterCubit()),
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => ClassesCubit()..getClasses()),
        BlocProvider(create: (context) => SelectedClassCubit()),
      ], 
      child: const AuthHomePage()
    );
  }
}