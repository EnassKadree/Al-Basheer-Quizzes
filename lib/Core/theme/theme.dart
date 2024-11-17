import 'package:albasheer/Core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  //variables
  static late Color primaryColor;
  static late Color secondaryColor;
  static late Color scaffoldBackgroundColor;
  static late Color surfaceContainer;
  static late Color secondaryContainer;
  static late Color primaryContainer;

  static ThemeData get lightTheme 
  {
    // colors
    primaryColor = AppColors.lightNavyColor;
    secondaryColor = AppColors.yellowColor;
    scaffoldBackgroundColor = const Color(0xffffffff);
    surfaceContainer = Colors.white;
    primaryContainer = const Color(0xffD5D5D5);
    secondaryContainer = const Color(0xff888888);

    // theme light
    return ThemeData(
      fontFamily: "Cairo",
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      iconTheme: const IconThemeData(color: Colors.black),
      // color system
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        surfaceContainer: surfaceContainer,
        brightness: Brightness.light,
        secondaryContainer: secondaryContainer,
        primaryContainer: primaryContainer,
      ),
      // appbar
      appBarTheme: AppBarTheme(
        shadowColor: Colors.black,
        backgroundColor: scaffoldBackgroundColor,
        surfaceTintColor: Colors.white,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        // titleTextStyle: const TextStyle(
        //   color: Colors.black,
        //   fontSize: 20,
        //   fontFamily: "Cairo",
        // ),
      ),
      // textTheme
      // textTheme: const TextTheme(
      //   bodyLarge: TextStyle(color: Colors.black),
      //   bodyMedium: TextStyle(color: Colors.black87),
      //   titleLarge: TextStyle(color: Colors.black, fontSize: 20),
      // ),

      //input decoration
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: secondaryContainer, fontSize: 15),
        floatingLabelStyle: TextStyle(color: primaryContainer, fontSize: 15),
        suffixIconColor: secondaryContainer,
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryContainer, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryContainer, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryContainer, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryContainer, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      //elevation ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(100, 40),
          backgroundColor: Colors.white.withOpacity(0.4),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ),
    );
  }
}
