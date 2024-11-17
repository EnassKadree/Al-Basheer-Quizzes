import 'package:flutter/material.dart';

import 'components/auth_page_header.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold
    (
      body: ListView
      (
        children:  
        [
          AuthPageHeader
          (
            widget: Column
            (
              crossAxisAlignment: CrossAxisAlignment.start,
              children: 
              [
                TextFormField()
              ],
            ),
          ),
        ],
      ),
    );
  }
}
