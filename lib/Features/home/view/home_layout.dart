import 'package:albasheer/Features/home/controller/quotes/quotes_cubit.dart';
import 'package:albasheer/Features/passedQuizzes/view/passed_quizzes.dart';
import 'package:albasheer/Features/home/view/home_page.dart';
import 'package:albasheer/Features/popup/controller/subjects/subjects_cubit.dart';
import 'package:albasheer/Features/profile/view/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../passedQuizzes/controller/passedQuizzes/passed_quizzes_cubit.dart';
import '../controller/navigationbar/bottom_nav_cubit.dart';
import 'components/custom_bottom_navigation_bar.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});
  static const _pages = [HomePage(), PassedQuizzesPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) 
  {
    return Scaffold
    (
      extendBodyBehindAppBar: true,
      //appBar: const CustomHomeAppBar(),
      bottomNavigationBar: const CustomBottomNavigationBar(),
      body: BlocBuilder<BottomNavCubit, int>
      (
        builder: (context, state) 
        {
          return _pages[state];
        },
      ),
    );
  }
}

class HomeLayoutWrapper extends StatelessWidget 
{
  const HomeLayoutWrapper({super.key});

  @override
  Widget build(BuildContext context) 
  {
    return MultiBlocProvider
    (
      providers: 
      [
        BlocProvider(create: (context) => BottomNavCubit()), 
        BlocProvider(create: (context) => SubjectsCubit()..getSubjects()), 
        BlocProvider(create: (context) => PassedQuizzesCubit()..getQuizzes()), 
        BlocProvider(create: (context) => QuotesCubit()..getQuotes()), 
      ], 
      child: const HomeLayout()
    );
  }
}