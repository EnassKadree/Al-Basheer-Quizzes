
import 'package:flutter/material.dart';

class CustomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.lineTo(0, size.height); // Start at the bottom left
    path.quadraticBezierTo(
      32, // Control point x
      size.height - 32, // Control point y
      size.width - 32, // End point x
      size.height - 32, // End point y
    );
    path.lineTo(size.width, 0); // Go to the top-right corner
    path.close(); // Complete the path
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false; // No need to reclip unless dimensions change
  }
}