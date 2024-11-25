import 'package:albasheer/Features/app/data%20source/user_data_source.dart';
import 'package:albasheer/Features/home/view/home_layout.dart';
import 'package:albasheer/Features/popup/controller/chooseQuiz/choose_quiz_cubit.dart';
import 'package:albasheer/Features/quizzes/controller/add_quiz/add_quiz_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Core/constants/app_colors.dart';
import 'Core/di/di.dart';
import 'Core/theme/theme.dart';
import 'Features/app/model/user.dart';
import 'Features/app/user/user_cubit.dart';
import 'Features/auth/view/auth_home_page.dart';

late SharedPreferences prefs;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.darkNavyColor,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark));
  prefs = await SharedPreferences.getInstance();

  final User? user = UserDataSource().getUser();
  final userCubit = UserCubit();

  if (user != null) {
    userCubit.login(user);
  }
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
        providers: [
          BlocProvider(create: (context) => ChooseQuizCubit(),),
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
          home: Builder(builder: (context) {
            setupLocator(context);
            final user = context.read<UserCubit>().state;
            if (user != null) {
              return const HomeLayoutWrapper();
            } else {
              return const AuthHomePageWrapper();
            }
          }),
        ),
      ),
    );
  }
}
