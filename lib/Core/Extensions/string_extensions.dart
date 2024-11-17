import 'dart:typed_data';
import 'package:intl/intl.dart' as intl;


extension StringExtension on String? {


  //page balance feed calculate amount after discount
  String afterDisc(int presentage) {
    if (this!.isNotEmpty) {
      return (((100 - presentage) / 100) * double.parse(this!))
          .toStringAsFixed(2)
          .toString();
    } else {
      return "0.0";
    }
  }

  //page balance withdrawal calculate Syrian amount
  String companyPrice(String amount, String priceToday) {
    if (this!.isNotEmpty) {
      return (double.parse(amount) * double.parse(priceToday)).toString();
    } else {
      return "0.0";
    }
  }

  bool get isNumeric => num.tryParse(this!) != null ? true : false;

  String get dateIsNull => this ?? DateTime.now().toString();

  //convert image to base64
  Uint8List get base64ToImage {
    final UriData? data = Uri.parse(this!).data;
    Uint8List myImage = data!.contentAsBytes();
    return myImage;
  }

  //confirm format date
  // String get dateOrder =>
  //     DateFormat('MM/dd/yyyy').format(DateTime.parse(this!));

  String get priceOrder =>
      intl.NumberFormat.decimalPattern().format(double.parse(this!));

  DateTime get convertToDate => DateTime.utc(
        int.parse(this!.split(" ").first.split("-")[0]),
        int.parse(this!.split(" ").first.split("-")[1]),
        int.parse(this!.split(" ").first.split("-")[2]),
      );
}
