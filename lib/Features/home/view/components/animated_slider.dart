
import 'dart:async';

import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/shadows_constatns.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../app/model/quote.dart';

class QuotesSlider extends StatefulWidget 
{
  const QuotesSlider({super.key, required this.quotes});
  final List<Quote> quotes;

  @override
  State<QuotesSlider> createState() => _QuotesSliderState();
}

class _QuotesSliderState extends State<QuotesSlider> {
  final controller = PageController
  (
    initialPage: 0,
    viewportFraction: .8,
  );

  int currentPage = 0;
  Timer? timer;

  @override
  void initState() 
  {
    super.initState();
    startAutoScroll();
  }

  @override
  void dispose() 
  {
    stopAutoScroll();
    controller.dispose();
    super.dispose();
  }

  void startAutoScroll() 
  {
    timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) 
    {
      if (currentPage < widget.quotes.length - 1) 
      {
        currentPage++;
      } else 
      {
        currentPage = 0;
      }
      controller.animateToPage
      (
        currentPage,
        duration: const Duration(seconds: 2),
        curve: Curves.ease,
      );
    });
  }

  void stopAutoScroll() 
  {
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) 
  {
    return Transform.scale(
      scale: 1,
      child: ClipPath(
        //clipper: MyCustomClipper(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height / 4,
          child: PageView.builder(
            controller: controller,
            itemCount: widget.quotes.length,
            onPageChanged: (int page) {
              setState(() {
                currentPage = page;
              });
            },
            itemBuilder: (context, index) 
            {
              double scale = currentPage == index ? 1.0 : 0.9; 
              return AnimatedScale(
                scale: scale,
                duration: const Duration(milliseconds: 500),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: currentPage == index ? ShadowsConsts.sm : null,
                    gradient: const LinearGradient(
                      colors: AppColors.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    //color: Colors.white,
                   //border: Border.all(width: 1.5, color: AppColors.lightYellowColor)
                  ),
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: Text(
                      widget.quotes[index].content ?? '',
                      style: const TextStyle(
                        color: AppColors.lightYellowColor,
                        fontSize: 18,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                  ),
                ).staggerListVertical(index),
              );
            },
          ),
        ),
      ),
    );
  }
}


class MyCustomClipper extends CustomClipper<Path>
{
  @override
  Path getClip(Size size) 
  {
    double w = size.width;
    double h = size.height;

    final path = Path();

    path.lineTo(0, h);
    path.quadraticBezierTo
    (
      w/2, h-50, 
      w, h
    );
    path.lineTo(w, 0);
    path.quadraticBezierTo
    (
      w/2, 50, 
      0, 0
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) 
  {
    return false;
  }
}
