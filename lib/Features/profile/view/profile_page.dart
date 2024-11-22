import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../app/data source/user_data_source.dart';
import '../../auth/view/auth_home_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(onPressed: ()
      {
        UserDataSource().clearUser();
        context.pushAndRemoveAll(const AuthHomePageWrapper());
      }, icon: const Icon(Iconsax.logout, size: 32, color: Colors.black,)),
    );
  }
}