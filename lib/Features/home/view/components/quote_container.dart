
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/constants/shadows_constatns.dart';
import '../../../app/model/quote.dart';

class QuoteContainer extends StatelessWidget {
  const QuoteContainer({
    super.key,
    required this.quote,
  });

  final Quote quote;

  @override
  Widget build(BuildContext context) {
    return Container
    (
      decoration: BoxDecoration
      (
        gradient: const LinearGradient
        (
          colors: AppColors.gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: ShadowsConsts.sm,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Text(
          quote.content ?? '',
          style: const TextStyle(
            color: AppColors.lightYellowColor,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
          softWrap: true,
        ),
      ),
    );
  }
}
