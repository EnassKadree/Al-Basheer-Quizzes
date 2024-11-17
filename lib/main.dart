import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Core/di/di.dart';
import 'Core/theme/theme.dart';

void main() {
  runApp(const AlBasheer());
}

class AlBasheer extends StatelessWidget 
{
  const AlBasheer({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return ScreenUtilInit
    (
      child: MaterialApp
      (
        theme: AppTheme.lightTheme,
        home: Builder(builder: (context) 
        {
          setupLocator(context);
          return const LoginPage();
        }),
      ),
    );
  }
}

class LoginPage extends StatelessWidget 
{
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}