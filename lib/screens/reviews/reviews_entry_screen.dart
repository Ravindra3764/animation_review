import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../animations/fade_slide_in.dart';
import '../../controllers/review_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../models/review_card_model.dart';
import '../../widgets/floating_card.dart';

class ReviewsEntryScreen extends StatelessWidget {
  const ReviewsEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController(), permanent: true);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeSlideIn(
                delay: const Duration(milliseconds: 80),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Review',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                      ),
                    ),
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              const FadeSlideIn(
                delay: Duration(milliseconds: 160),
                child: Text(
                  'Track sentiment, respond fast, and improve.',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideIn(
                delay: const Duration(milliseconds: 260),
                child: _BentoGrid(cards: controller.homepageCards),
              ),
              const SizedBox(height: 28),
              FadeSlideIn(
                delay: const Duration(milliseconds: 460),
                child: _ActionRow(
                  onExplore: () => context.push('/reviews/slides'),
                  onSubmit: () => context.push('/submission'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BentoGrid extends StatelessWidget {
  final List<ReviewCardModel> cards;

  const _BentoGrid({required this.cards});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 210,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: FloatingCard(
                  data: cards[0],
                  delay: const Duration(milliseconds: 0),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                flex: 2,
                child: FloatingCard(
                  data: cards[1],
                  delay: const Duration(milliseconds: 250),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 190,
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: FloatingCard(
                  data: cards[2],
                  delay: const Duration(milliseconds: 500),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                flex: 3,
                child: FloatingCard(
                  data: cards[3],
                  delay: const Duration(milliseconds: 750),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  final VoidCallback onExplore;
  final VoidCallback onSubmit;

  const _ActionRow({required this.onExplore, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ActionTile(
            label: 'Explore',
            icon: Icons.swap_horiz_rounded,
            color: AppColors.primary,
            onTap: onExplore,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _ActionTile(
            label: 'New Review',
            icon: Icons.add_circle_outline_rounded,
            color: AppColors.accent,
            onTap: onSubmit,
          ),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionTile({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(color: color, fontWeight: FontWeight.w700),
              ),
            ),
            Icon(Icons.arrow_forward_rounded, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
