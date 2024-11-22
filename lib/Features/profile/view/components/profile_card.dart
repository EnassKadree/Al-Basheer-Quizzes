
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget 
{
  const ProfileCard({
    super.key, required this.title, required this.subtitle,
  });
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) 
  {
    return Padding
    (
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Card
      (
        color: const Color.fromARGB(255, 255, 254, 245),
        elevation: 2,
        child: ListTile
        (
          title: Text
          (
            title, 
            style: StylesConsts.userInfoTitle,
          ),
          subtitle: Padding
          (
            padding: const EdgeInsets.only(right: 16),
            child: Text(subtitle, style: StylesConsts.userInfoContent)),
        ),
      ),
    );
  }
}
