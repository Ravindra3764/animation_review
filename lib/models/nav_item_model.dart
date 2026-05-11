import 'package:flutter/material.dart';

class NavItemModel {
  final String label;
  final IconData icon;
  final IconData activeIcon;

  const NavItemModel({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });
}

const List<NavItemModel> kBottomNavItems = [
  NavItemModel(
    label: 'Ratings',
    icon: Icons.star_outline_rounded,
    activeIcon: Icons.star_rounded,
  ),
  NavItemModel(
    label: 'Reviews',
    icon: Icons.rate_review_outlined,
    activeIcon: Icons.rate_review_rounded,
  ),
  NavItemModel(
    label: 'Roadshows',
    icon: Icons.directions_car_outlined,
    activeIcon: Icons.directions_car_rounded,
  ),
  /* NavItemModel(
    label: 'Reps',
    icon: Icons.people_outline_rounded,
    activeIcon: Icons.people_rounded,
  ), */
  /* NavItemModel(
    label: 'Loan',
    icon: Icons.account_balance_outlined,
    activeIcon: Icons.account_balance_rounded,
  ), */
];
