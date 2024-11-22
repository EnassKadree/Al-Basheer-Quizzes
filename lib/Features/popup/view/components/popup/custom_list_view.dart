import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class CustomAnimationListView extends StatelessWidget {
  final int itemCount;
  final Widget? Function(BuildContext, int) itemBuilder;
  final ScrollController? scrollController;
  final Axis scrollDirection;
  final double? separatedSize;
  final double paddingVertical;
  final double paddingHorizontal;
  final bool isScrollable;

  const CustomAnimationListView({
    Key? key,
    required this.itemCount,
    required this.itemBuilder,
    this.isScrollable = true,
    this.scrollDirection = Axis.vertical,
    this.scrollController,
    this.separatedSize,
    this.paddingVertical = 20,
    this.paddingHorizontal = 20,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: ListView.separated(
        controller: scrollController,
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(
          vertical: scrollDirection == Axis.vertical ? paddingVertical : 0,
          horizontal:
              scrollDirection == Axis.horizontal ? paddingHorizontal : 0,
        ),
        physics: isScrollable
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        scrollDirection: scrollDirection,
        itemCount: itemCount,
        separatorBuilder: (context, index) => SizedBox(
          height: scrollDirection == Axis.vertical ? separatedSize?.h : null,
          width: scrollDirection == Axis.horizontal ? separatedSize?.w : null,
        ),
        itemBuilder: itemBuilder,
      ),
    );
  }
}
