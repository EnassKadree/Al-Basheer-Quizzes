import 'package:albasheer/Core/functions/functions.dart';
import 'package:easy_latex/easy_latex.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

extension StringExtension on String? 
{
  Widget get toLatex => Latex
  (
    Functions().formatLatex(this ?? ''), 
    wrapMode: LatexWrapMode.smart,
    color: AppColors.midNavyColor,
    fontSize: 22,
    parsing: ParsingMode.minorErrorsAsRedPlaceholders,
    locale: 'en',
    textAlign: MultiLineTextAlign.center,
  );
}
