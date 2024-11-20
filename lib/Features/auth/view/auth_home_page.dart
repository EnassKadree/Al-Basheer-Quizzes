import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Features/auth/view/login_form.dart';
import 'package:albasheer/Features/auth/view/signup_form.dart';
import 'package:flutter/material.dart';

import '../../../Core/theme/styles.dart';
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
                      Text('تسجيل حساب', style: Styles.tabText,),
                      Text('تسجيل الدخول', style: Styles.tabText,),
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
