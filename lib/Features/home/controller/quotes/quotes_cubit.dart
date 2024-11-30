import 'package:albasheer/Core/base/base_cubit.dart';
import 'package:meta/meta.dart';

import '../../../../Core/network/api.dart';
import '../../../../Core/network/end_point.dart';
import '../../../app/model/quote.dart';
import '../../../app/model/user.dart';

part 'quotes_state.dart';

class QuotesCubit extends BaseCubit<QuotesState> 
{
  QuotesCubit() : super(QuotesInitial());

  final String endPoint = '${EndPoint.baseUrl}${EndPoint.quotes}';

  Future<void> getQuotes() async
  {
    emit(QuotesLoading());

    await executeWithCatch
    (
      action: () async
      {
        User user = await requireUser();
        Map<String,dynamic> response = await Api().get(url: endPoint,token: user.token);
        
        List<Quote> quotes = parseResponse<Quote>
        (
          response: response,
          fromJson: (data) => Quote.fromJson(data),
        );
        emit(QuotesSuccess(quotes));
      }, 
      emit: emit, 
      failureStateBuilder: (message) => QuotesFailure(message)
    );
  }
}
