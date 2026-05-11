import 'package:flutter/material.dart';

class TornPaperClipper extends CustomClipper<Path> {
  final double toothWidth;
  final double toothHeight;

  const TornPaperClipper({this.toothWidth = 14, this.toothHeight = 10});

  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height - toothHeight);
    final teeth = (size.width / toothWidth).floor();
    final actualWidth = size.width / teeth;
    for (int i = teeth - 1; i >= 0; i--) {
      final midX = i * actualWidth + actualWidth / 2;
      path.lineTo(midX, size.height);
      final leftX = i * actualWidth;
      path.lineTo(leftX, size.height - toothHeight);
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
