part of 'functions.dart';

extension InputValidator on  Functions
{
  String? nameValidator(String? value, BuildContext context) 
  {
    if (value == null || value.isEmpty) {
      return 'الحقل مطلوب';
    } else if (value.length < 8) {
      return 'الاسم قصير جداً';
    } else if (value.length > 50) {
      return 'الاسم طويل جداً';
    } else {
      return null;
    }
  }

  String? passwordValidator(String? value, BuildContext context) 
  {
    if (value == null || value.isEmpty) {
      return 'الحقل مطلوب';
    } else if (value.length < 8) {
      return 'كلمة السر قصيرة جداً';
    } else if (value.length > 20) {
      return 'كلمة السر طويلة جداً';
    } else {
      return null;
    }
  }

  // String? phoneValidator(String? value, BuildContext context) 
  // {
    // final RegExp phoneRegex = RegExp(
    //   r"^(\+966\s?5\d{1}\s?\d{3}\s?\d{4}|00966\s?5\d{1}\s?\d{3}\s?\d{4}|05\d{1}\s?\d{3}\s?\d{4})$"
    // );
    // if (value == null || value.isEmpty) {
    //   return JsonConstants.required.t(context);
    // } else if (!phoneRegex.hasMatch(value)) {
    //   return JsonConstants.invalidPhone.t(context);
    // } else {
      // return null;
  //   }
  // }

  String? phoneValidator(String? value, BuildContext context) 
  {
    final RegExp phoneRegex = RegExp(
      r"^(?:\+963|00963|0)?9\s?\d{3}\s?\d{3}\s?\d{2}$|^(?:\+963|00963|0)?(1[1-9]|2[1-9]|3[1-9]|4[1-3])\s?\d{2,3}\s?\d{2,3}\s?\d{2}$"
    );
    
    if (value == null || value.isEmpty) {
      return 'الحقل مطلوب';
    } 
    else if (!phoneRegex.hasMatch(value.replaceAll(RegExp(r'\s'), ''))) {
      return 'صيغة الهاتف غير صحيحة';
    } 
    else {
      return null;
    }
  }



}
