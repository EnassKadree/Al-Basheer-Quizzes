import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class CustomAnimationGridView extends StatelessWidget {
  final int itemCount;
  final ScrollPhysics? physics;
  final double maxCrossAxisExtent;
  final double? mainAxisExtent;
  final ScrollController controller;
  final Widget? Function(BuildContext, int) itemBuilder;

  const CustomAnimationGridView({
    required this.physics,
    required this.itemCount,
    required this.itemBuilder,
    required this.maxCrossAxisExtent,
    required this.mainAxisExtent,
    super.key, required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: GridView.builder(
        controller: controller,
        shrinkWrap: true,
        itemCount: itemCount,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.vertical,
        physics: physics,
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: maxCrossAxisExtent,
          mainAxisSpacing: 10.h, // spacing between rows
          crossAxisSpacing: 10.w, // spacing between columns
          mainAxisExtent: mainAxisExtent, //height the widget
        ),
        itemBuilder: itemBuilder,
      ),
    );
  }
}
