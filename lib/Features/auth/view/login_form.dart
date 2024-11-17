import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';

import '../../../Core/theme/styles.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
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
          const Text('أهلاً مجدداً!', style: Styles.titleText),
          16.spaceH,
          TextFormField(
            decoration: const InputDecoration(labelText: 'اسم المستخدم'),
          ),
          12.spaceH,
          TextFormField(
            decoration: const InputDecoration(labelText: 'كلمة السر'),
            obscureText: true,
          ),
        ],
      ),
    );
  }
}