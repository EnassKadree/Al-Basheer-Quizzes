
import 'package:albasheer/Core/Extensions/context_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/app/data%20source/user_data_source.dart';
import 'package:albasheer/Features/auth/view/auth_home_page.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../Core/constants/app_assets.dart';

class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget 
{
  const CustomHomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) 
  {
    return AppBar
    (
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: false,
      title: Image.asset(AppAssets.logo2String, width: 100,).staggerListVertical(0),
      actions: 
      [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: IconButton
          (
            onPressed: ()
            {
              UserDataSource().clearUser();
              context.pushAndRemoveAll(const AuthHomePageWrapper());
            }, 
            icon: const Icon(Iconsax.logout)
          ).staggerListVertical(1),
        )
      ]
    );
  }
}