import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

abstract class Styles 
{
  static const TextStyle titleText = TextStyle
  (
    color: AppColors.yellowColor, 
    fontSize: 32,
    fontWeight: FontWeight.bold
  );

  static const TextStyle tabText = TextStyle
  (
    
    fontSize: 18,
    fontWeight: FontWeight.bold
  );
}