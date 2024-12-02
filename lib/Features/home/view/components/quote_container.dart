
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../Core/constants/app_colors.dart';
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
        gradient: LinearGradient
        (
          colors: AppColors.quotesColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight
        ),
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: const BorderRadius.all(Radius.circular(16)),
        border: Border.all(color: AppColors.beige)
        //boxShadow: ShadowsConsts.sm,
      ),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Stack
      (
        children: 
        [
          const Align
          (
            alignment: Alignment.topRight,
            child: Icon(Iconsax.quote_down, color: AppColors.yellowColor, size: 24,)
          ),
          Center(
            child: Text(
              quote.content ?? '',
              style: const TextStyle(
                color: AppColors.midNavyColor,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
              softWrap: true,
            ),
          ),
          const Align
          (
            alignment: Alignment.bottomLeft,
            child: Icon(Iconsax.quote_up, color: AppColors.yellowColor, size: 24,)
          ),
        ],
      ),
    );
  }
}
