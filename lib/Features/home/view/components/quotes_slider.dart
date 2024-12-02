import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/model/quote.dart';
import '../../controller/slider/slider_cubit.dart';
import 'quote_container.dart';

class QuotesSlider extends StatelessWidget 
{
  const QuotesSlider({super.key, required this.quotes});
  final List<Quote> quotes;

  @override
  Widget build(BuildContext context) {
    final controller = PageController(
      initialPage: 0,
      viewportFraction: .8,
    );

    return BlocProvider(
      create: (context) {
        final cubit = QuotesSliderCubit();
        cubit.startAutoScroll(context, controller, quotes.length);
        return cubit;
      },
      child: BlocBuilder<QuotesSliderCubit, int>(
        builder: (context, currentPage) {
          return SizedBox(
            height: MediaQuery.of(context).size.height / 4.5,
            child: PageView.builder(
              controller: controller,
              itemCount: quotes.length,
              onPageChanged: (int page) {
                context.read<QuotesSliderCubit>().emit(page); 
              },
              itemBuilder: (context, index) {
                double scale = currentPage == index ? 1.0 : 0.9;
                return AnimatedScale
                (
                  scale: scale,
                  duration: const Duration(milliseconds: 500),
                  child: QuoteContainer(quote: quotes[index]).staggerListVertical(index),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
