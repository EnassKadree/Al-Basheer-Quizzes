import 'package:albasheer/Features/quizzes/controller/add_quiz/add_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Core/functions/functions.dart';
import 'Core/theme/theme.dart';
import 'Features/app/user/user_cubit.dart';

late SharedPreferences prefs;
void main() async 
{
  WidgetsFlutterBinding.ensureInitialized();
  Functions().changeSystemUI();
  prefs = await SharedPreferences.getInstance();

  UserCubit userCubit = Functions().checkLocalUser();
  runApp(BlocProvider(
    create: (context) => userCubit,
    child: const AlBasheer(),
  ));
}

class AlBasheer extends StatelessWidget {
  const AlBasheer({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      child: MultiBlocProvider
      (
        providers: 
        [
          BlocProvider(create: (context) => AddQuizCubit(),),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ar', ''),
          ],
          locale: const Locale('ar', ''),
          home: Functions().buildHomeScreen(),
        ),
      ),
    );
  }


}
