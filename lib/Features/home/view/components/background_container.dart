
import 'package:flutter/material.dart';

import '../../../../Core/clipper/custom_clipper2.dart';
import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/shadows_constatns.dart';

class BackgroundContainer extends StatelessWidget {
  const BackgroundContainer({
    super.key, this.height,
  });
  final double? height;

  @override
  Widget build(BuildContext context) {
    return ClipPath
    (
      clipper: CustomCurveClipper2(),
      child: Container
      (
        padding: EdgeInsets.zero,
        height: height ?? MediaQuery.of(context).size.height/2,
        decoration: BoxDecoration
        (
          boxShadow: ShadowsConsts.sm,
          gradient: const LinearGradient
          (
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: AppColors.gradientColors
          )
        ),
      ),
    );
  }
}