
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';

import '../../controller/navigationbar/bottom_nav_cubit.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavCubit, int>
    (
      builder: (context, state) 
      {
        return BottomNavigationBar
        (
          currentIndex: state,
          onTap: (index) => context.read<BottomNavCubit>().updateTab(index),
          items: 
          const 
          [ 
            BottomNavigationBarItem(icon: Icon(Iconsax.bookmark), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Iconsax.tick_square), label: 'الامتحانات المنتهية'),
            BottomNavigationBarItem(icon: Icon(Iconsax.user_tag), label: 'الملف الشخصي'),
          ]
        );
    });
  }
}