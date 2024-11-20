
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
      centerTitle: false,
      title: Image.asset(AppAssets.logo2String, width: 100,),
      actions: 
      [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: IconButton
          (
            onPressed: (){}, 
            icon: const Icon(Iconsax.logout)
          ),
        )
      ]
    );
  }
}