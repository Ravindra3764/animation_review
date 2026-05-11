import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/submission_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../models/sentiment_model.dart';
import '../../../widgets/sentiment_selector.dart';

class SentimentPage extends StatelessWidget {
  const SentimentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubmissionController>();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How was your experience?',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'Step 2 of 3 — pick a sentiment',
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 36),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Obx(
              () => SentimentSelector(
                selected: controller.selectedSentiment.value,
                onSelected: controller.selectSentiment,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Obx(() {
            final s = controller.selectedSentiment.value;
            if (s == null) {
              return const SizedBox.shrink();
            }
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: s.color.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(s.icon, color: s.color, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'You selected ${s.label}.',
                      style: TextStyle(
                        color: s.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
