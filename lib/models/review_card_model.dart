import 'package:flutter/material.dart';

class ReviewCardModel {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;

  const ReviewCardModel({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.gradient,
  });
}

class ReviewSlideModel {
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;

  const ReviewSlideModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.gradient,
  });
}
