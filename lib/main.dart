import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'Core/di/di.dart';
import 'Core/theme/theme.dart';
import 'Features/auth/view/auth_home_page.dart';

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
        localizationsDelegates: const 
        [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [ Locale('ar', ''), ],
        locale: const Locale('ar', ''),
        home: Builder(builder: (context) 
        {
          setupLocator(context);
          return const AuthHomePageWrapper();
        }),
      ),
    );
  }
}