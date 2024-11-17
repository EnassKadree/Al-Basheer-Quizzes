
import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_assets.dart';
import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/shadows_constatns.dart';

class AuthPageHeader extends StatelessWidget {
  const AuthPageHeader({
    super.key, required this.widget,
  });
  final Widget widget;

  @override
  Widget build(BuildContext context) {
    return Stack
    (
      children: [
        Container
        (
          width: double.infinity,
          decoration: const BoxDecoration
          (
            gradient: LinearGradient
            (
              colors: AppColors.gradientColors,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
          ),
          child: Column
          (
            children: 
            [
              SizedBox(height: MediaQuery.of(context).size.height/4,),
              Container
              (
                padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 16),
                decoration: BoxDecoration
                (
                  borderRadius: const BorderRadius.only
                  (topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                  color: context.colorScheme.surface,
                ),
                child: widget
              )
            ]
          ),
        ),
        Center
        (child: Container
        (
          decoration: BoxDecoration(boxShadow: ShadowsConstants.xl),
          child: Image.asset
          (AppAssets.logo1String, height: MediaQuery.of(context).size.height/4,color: AppColors.lightYellowColor,),
        )),
        // Center
        // (
        //   child: Column(
        //     children: 
        //     [
        //       SizedBox(height: MediaQuery.of(context).size.height/12,),
        //       Container
        //       (
        //         decoration: BoxDecoration
        //         (
        //           shape: BoxShape.circle,
        //           boxShadow: ShadowsConstants.sm
        //         ),
        //         child: const CircleAvatar
        //         (
        //           backgroundColor: AppColors.greyColor,
        //           radius: 80,
        //           backgroundImage: AssetImage(AppAssets.logo1String),
        //         ),
        //       ),
        //     ],
        //   )
        // )
      ],
    );
  }
}