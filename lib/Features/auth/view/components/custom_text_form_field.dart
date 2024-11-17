
import 'package:flutter/material.dart';

import '../../../../Core/functions/functions.dart';

class CustomTextFromField extends StatelessWidget {
  const CustomTextFromField({
    super.key, required this.label, required this.controller, required this.type,
  });
  final String label;
  final TextEditingController controller;
  final TextInputType type;
  
  @override
  Widget build(BuildContext context) {
    return TextFormField
    (
      obscureText: type == TextInputType.visiblePassword,
      keyboardType: type,
      decoration: InputDecoration(labelText: label),
      validator: (value)
      {
        if(type == TextInputType.phone)
        {return Functions().phoneValidator(value, context);}
        if(type == TextInputType.visiblePassword)
        {return Functions().passwordValidator(value, context);}
        return Functions().nameValidator(value, context);
      },
    );
  }
}