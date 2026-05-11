import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../animations/receipt_print_animation.dart';
import '../../../controllers/submission_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/receipt_widget.dart';

class ReceiptPage extends StatelessWidget {
  const ReceiptPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubmissionController>();
    final referenceId = DateTime.now()
        .millisecondsSinceEpoch
        .toString()
        .substring(6);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your receipt',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'Step 3 of 3 — printing now',
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 28),
          _PrinterAssembly(
            child: Obx(
              () => ReceiptPrintAnimation(
                key: ValueKey(controller.receiptGenerated.value),
                child: ReceiptWidget(
                  customerName: controller.customerName.value,
                  sentiment: controller.selectedSentiment.value,
                  comment: controller.comment.value,
                  referenceId: referenceId,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _PrinterAssembly extends StatelessWidget {
  final Widget child;

  const _PrinterAssembly({required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Printer body
        Container(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1F2937), Color(0xFF111827)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  _StatusDot(color: AppColors.positive),
                  const SizedBox(width: 6),
                  _StatusDot(color: AppColors.neutral),
                  const SizedBox(width: 6),
                  _StatusDot(color: AppColors.negative),
                  const Spacer(),
                  const Text(
                    'PRINTING…',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Output slot
              Container(
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 6,
                      spreadRadius: -2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Paper exiting
        ClipRect(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _StatusDot extends StatelessWidget {
  final Color color;

  const _StatusDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.6),
            blurRadius: 6,
          ),
        ],
      ),
    );
  }
}
