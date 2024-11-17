part of 'functions.dart';

extension Calculator on Functions
{
  String calculateTotal(String? serviceFee, String? addedTax)
  {
    double total = double.parse(serviceFee ?? "0") + double.parse(addedTax ?? "0");
    return total.toString();
  }

  String calculateTax(String? priceString)
  {
    if(priceString == null) return '';
    double price = double.parse(priceString);
    double tax = (price * .15).roundToDouble();
    return tax.toString();
  }

  bool isCurrentAppointment(String? dateString)
  {
    if(dateString == null) return false;
    DateTime parsedDate = DateTime.parse(dateString);

    DateTime currentDate = DateTime.now();
    Duration difference = parsedDate.difference(currentDate);

    return !difference.isNegative;
  }
}