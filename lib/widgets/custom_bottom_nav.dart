import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import '../core/theme/app_colors.dart';
import '../models/nav_item_model.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const navHeight = 76.0;
    const horizontalPadding = 20.0;
    const borderRadius = 38.0;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(
        horizontalPadding,
        0,
        horizontalPadding,
        16,
      ),
      child: SizedBox(
        height: navHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Soft drop shadow under the glass
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  margin: const EdgeInsets.only(top: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 32,
                        offset: const Offset(0, 16),
                      ),
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.12),
                        blurRadius: 28,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.08),
                        blurRadius: 36,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Liquid glass bar
            LiquidGlass.withOwnLayer(
              shape: const LiquidRoundedSuperellipse(
                borderRadius: borderRadius,
              ),
              clipBehavior: Clip.antiAlias,
              settings: LiquidGlassSettings(
                glassColor: Colors.white.withValues(alpha: 0.18),
                thickness: 18,
                blur: 6,
                lightIntensity: 1.2,
                ambientStrength: 0.25,
                chromaticAberration: 0.6,
                refractiveIndex: 1.25,
                saturation: 1.4,
                lightAngle: 0.35 * math.pi,
              ),
              child: SizedBox(
                width: double.infinity,
                height: navHeight,
                child: Stack(
                  children: [
                    // Glass sheen (top inner highlight)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.0),
                              Colors.white.withValues(alpha: 0.85),
                              Colors.white.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Active pill
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final itemCount = kBottomNavItems.length;
                        final itemWidth = constraints.maxWidth / itemCount;
                        return AnimatedPositioned(
                          duration: const Duration(milliseconds: 420),
                          curve: Curves.easeOutCubic,
                          left: itemWidth * selectedIndex + 10,
                          top: 10,
                          bottom: 10,
                          width: itemWidth - 20,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.white.withValues(alpha: 0.9),
                                  Colors.white.withValues(alpha: 0.55),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.85),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary
                                      .withValues(alpha: 0.22),
                                  blurRadius: 18,
                                  offset: const Offset(0, 6),
                                ),
                                BoxShadow(
                                  color: Colors.white.withValues(alpha: 0.7),
                                  blurRadius: 8,
                                  offset: const Offset(0, -2),
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    // Items
                    Row(
                      children: List.generate(kBottomNavItems.length, (i) {
                        final item = kBottomNavItems[i];
                        final isActive = i == selectedIndex;
                        return Expanded(
                          child: _NavItem(
                            item: item,
                            isActive: isActive,
                            onTap: () => onTap(i),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final NavItemModel item;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, anim) =>
                  ScaleTransition(scale: anim, child: child),
              child: Icon(
                isActive ? item.activeIcon : item.icon,
                key: ValueKey(isActive),
                color: isActive ? AppColors.primary : AppColors.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 280),
              style: TextStyle(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                color: isActive ? AppColors.primary : AppColors.textSecondary,
                letterSpacing: 0.2,
              ),
              child: Text(item.label),
            ),
          ],
        ),
      ),
    );
  }
}
