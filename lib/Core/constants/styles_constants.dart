import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class StylesConsts 
{
  static const TextStyle titleText = TextStyle
  (
    color: AppColors.yellowColor, 
    fontSize: 32,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle tabText = TextStyle
  (
    
    fontSize: 18,
    fontWeight: FontWeight.bold
  );

  static const TextStyle dialogTitle = TextStyle
  (
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.lightNavyColor,
    fontFamily: 'Cairo',
  );

  static TextStyle errorDialogTitle = TextStyle
  (
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.errorColor,
    fontFamily: 'Cairo',
  );

  static const TextStyle dialogContent = TextStyle
  (
    fontSize: 14,
    color: AppColors.darkNavyColor,
    fontFamily: 'Cairo',
  );

  static const TextStyle dropDownText = TextStyle
  (
    color: AppColors.midNavyColor,
    fontFamily: 'Cairo',
    fontSize: 14
  );
}