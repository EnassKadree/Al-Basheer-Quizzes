
import 'package:flutter/material.dart';

class CustomCurveClipper2 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.lineTo(0, size.height); 
    path.quadraticBezierTo(
      size.width * .5, 
      size.height * .65, 
      size.width, 
      size.height * .75, 
    );
    path.lineTo(size.width, 0); 
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false; 
  }
}