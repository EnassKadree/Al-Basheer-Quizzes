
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
    return Stack
    (
      children: 
      [
        AnimatedContainer
        (
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
          height: height,
          width: double.infinity, 
          child: ClipPath
          (
            clipper: CustomCurveClipper2(),
            child: Container
            (
              constraints: BoxConstraints
              (
                maxHeight: MediaQuery.of(context).size.height/2
              ),
              height: height,
              padding: EdgeInsets.zero,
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
          ),
        ),
      ],
    );
  }
}