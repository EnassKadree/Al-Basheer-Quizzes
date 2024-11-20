import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/auth/view/components/custom_text_form_field.dart';
import 'package:flutter/material.dart';

import '../../../Core/constants/styles_constants.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final usernameCon = TextEditingController(); 
    final passwordCon = TextEditingController(); 
    return Scaffold(
      bottomNavigationBar: 
      SizedBox
      (
        width: double.infinity,
        child: ElevatedButton
        (
          onPressed: (){}, 
          child: const Text('تسجيل الدخول')
        )
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('أهلاً مجدداً!', style: StylesConsts.titleText),
          16.spaceH,
          CustomTextFromField(label: 'اسم المستخدم', controller: usernameCon, type: TextInputType.name),
          12.spaceH,
          CustomTextFromField(label: 'كلمة السر', controller: passwordCon, type: TextInputType.visiblePassword)
        ],
      ).staggerListVertical(0),
    );
  }
}