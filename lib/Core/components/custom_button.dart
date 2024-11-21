import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget 
{
  const CustomButton({super.key, required this.title, this.onPressed});
  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) 
  {
    return SizedBox
    (
      width: double.infinity,
      child: ElevatedButton
      (
        onPressed: onPressed,
        child: Text(title)
      )
      );
  }
}