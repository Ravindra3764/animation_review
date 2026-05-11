import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/nav_controller.dart';
import '../../models/nav_item_model.dart';
import '../../widgets/custom_bottom_nav.dart';
import '../placeholders/placeholder_screen.dart';
import '../reviews/reviews_entry_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.put(NavController(), permanent: true);

    final allTabs = <Widget>[
      const PlaceholderScreen(
        title: 'Ratings',
        subtitle: 'Track scores at a glance.',
        icon: Icons.star_rounded,
        gradient: [Color(0xFFF59E0B), Color(0xFFEF4444)],
      ),
      const ReviewsEntryScreen(),
      const PlaceholderScreen(
        title: 'Roadshows',
        subtitle: 'Plan and run your roadshows.',
        icon: Icons.directions_car_rounded,
        gradient: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
      ),
      const PlaceholderScreen(
        title: 'Representations',
        subtitle: 'Manage rep activity and notes.',
        icon: Icons.people_rounded,
        gradient: [Color(0xFFEC4899), Color(0xFFF43F5E)],
      ),
      const PlaceholderScreen(
        title: 'Loan',
        subtitle: 'Loans and applications hub.',
        icon: Icons.account_balance_rounded,
        gradient: [Color(0xFF10B981), Color(0xFF06B6D4)],
      ),
    ];
    // Only show tabs that have a corresponding nav item.
    final tabs = allTabs.take(kBottomNavItems.length).toList();

    return Scaffold(
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: nav.selectedIndex.value.clamp(0, tabs.length - 1),
          children: tabs,
        ),
      ),
      bottomNavigationBar: Obx(
        () => CustomBottomNav(
          selectedIndex: nav.selectedIndex.value.clamp(0, tabs.length - 1),
          onTap: nav.changeTab,
        ),
      ),
    );
  }
}
