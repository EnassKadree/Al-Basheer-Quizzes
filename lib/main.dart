import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Core/di/di.dart';
import 'Core/theme/theme.dart';
import 'Features/auth/view/login_page.dart';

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
        debugShowCheckedModeBanner: false,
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